import "package:caffeine/caffeine.dart";
import "package:fast_immutable_collections/fast_immutable_collections.dart";
import "package:ownsecret/cipher/model/bytes.dart";
import "package:ownsecret/cipher/model/cipher.dart";
import "package:ownsecret/cipher/model/entry_content.dart";
import "package:ownsecret/cipher/store/cipher.dart";
import "package:ownsecret/client/model/call_failure.dart";
import "package:ownsecret/client/store/connection.dart";
import "package:ownsecret/entries/model/entry.dart";
import "package:ownsecret/entries/model/holding.dart";
import "package:ownsecret/entries/model/sealing.dart";
import "package:ownsecret/entries/model/vault.dart";
import "package:ownsecret/entries/model/write.dart";
import "package:ownsecret/entries/store/entries.dart";
import "package:ownsecret/entries/store/holders.dart";
import "package:ownsecret/entries/store/resealing.dart";
import "package:ownsecret/entries/store/rewriting.dart";
import "package:ownsecret/gen/ownsecret/v1/common.pb.dart" as pb;
import "package:ownsecret/gen/ownsecret/v1/sync.pb.dart";
import "package:ownsecret/session/model/reach.dart";
import "package:ownsecret/session/model/session.dart";
import "package:ownsecret/session/store/session.dart";
import "package:ownsecret/sync/store/watch.dart";
import "package:ownsecret/undo/store/keeping.dart";

final entrySaved = Event<({String entryId, EntryContent content})>();

final entryKept = Event<({String entryId, EntryContent content})>();

final entryDeleted = Event<String>();

final shareDropped = Event<String>();

final invitationAccepted = Event<String>();

final entryRestored = Event<String>();

final writeForgotten = Event<void>();

final entryResealAsked = Event<String>();

final _writeQueued = Event<Stream<Edit<Write>> Function()>();

final write = Store<Write>.accum((ctx) {
  ctx.read(holders);

  ctx.on(_writeQueued).queue((act) => act());

  ctx
      .on(entrySaved)
      .run(
        (asked) =>
            ctx._working(() => ctx._saving(asked.entryId, asked.content)),
      );

  ctx
      .on(entryDeleted)
      .run(
        (entryId) => ctx._working(
          () => ctx._asking(
            (talking) => ctx._erasing(talking, entryId),
            entryId: entryId,
            shared: false,
          ),
        ),
      );

  ctx
      .on(shareDropped)
      .run(
        (entryId) => ctx._working(
          () => ctx._asking(
            (talking) => talking.drop(entryId),
            entryId: entryId,
            shared: true,
          ),
        ),
      );

  ctx
      .on(invitationAccepted)
      .run(
        (entryId) => ctx._working(
          () => ctx._taking((talking) => talking.accept(entryId)),
        ),
      );

  ctx
      .on(entryRestored)
      .run(
        (entryId) => ctx._working(
          () => ctx._taking((talking) => talking.restore(entryId)),
        ),
      );

  ctx.on(syncChanged).run((change) {
    if (change.change case WatchResponseChangeSharesWritten(
      :final sharesWritten,
    )) {
      _writeQueued(ctx, () => ctx.resealing(sharesWritten));
    }
  });

  ctx
      .on(entryResealAsked)
      .run((entryId) => _writeQueued(ctx, () => ctx.resealingAfresh(entryId)));

  ctx.on(entriesSeen).run((_) => _writeQueued(ctx, ctx.renewingKeys));

  ctx.on(writeForgotten).set((_) => const Write.idle());

  return const Write.idle();
});

extension on StoreAcc<Write> {
  void _working(Future<Write> Function() act) => _writeQueued(this, () async* {
    yield (_) => const Write.working();
    final awaited = await act();
    yield (_) => awaited;
  });

  Future<Write> _saving(String entryId, EntryContent content) async {
    final talking = read(vault);
    final held = read(session);
    if (talking == null || held is! SessionSignedIn) {
      return const Write.failed("This device holds no account.");
    }
    final standing = read(entries).entry(entryId, shared: false);
    try {
      final written = standing == null
          ? await _creating(talking, held, entryId, content)
          : await rewriting(standing, (now) async {
              if (now.content != content) {
                await keepingVersion(talking, held.material, now);
              }
              return resealed(talking, held, now, content);
            });
      reachObserved(this, const Reach.reachable());
      entryListed(this, written);
      entryKept(this, (entryId: entryId, content: content));
      return const Write.idle();
    } on VaultFailure catch (failure) {
      return _failing(failure);
    } on Object catch (error) {
      return Write.failed(CallFailure.unforeseen(error));
    }
  }

  Future<pb.Entry> _creating(
    Vault talking,
    SessionSignedIn held,
    String entryId,
    EntryContent content,
  ) async {
    final keys = read(cipher);
    final entryKey = keys.mintEntryKey(held.material);
    final sealedContent = await keys.sealedFor(
      entryKey: entryKey,
      content: content,
      ownerAccountId: held.account.accountId,
      entryId: entryId,
      version: VaultEntry.firstVersion,
    );
    final made = await talking.create(
      entryId: entryId,
      sealedContent: sealedContent,
      sealedEntryKey: await keys.keepEntryKey(held.material, entryKey, entryId),
    );
    if (Bytes.of(made.sealedContent) != sealedContent) {
      return rewriting(
        await standingAfresh(entryId),
        (now) => resealed(talking, held, now, content),
      );
    }
    holdersSeen(this, (
      entryId: entryId,
      holding: Holding(entryKey: entryKey, holders: const ISetConst({})),
    ));
    return made;
  }

  Future<void> _erasing(Vault talking, String entryId) {
    final standing = read(entries).entry(entryId, shared: false);
    final material = read(session).held;
    if (standing == null || material == null) {
      return talking.erase(entryId);
    }
    return rewriting(
      standing,
      (now) async => talking.erase(
        entryId,
        keptVersion: await keepingVersion(talking, material, now)
            ? now.version
            : 0,
      ),
    );
  }

  Future<Write> _taking(Future<pb.Entry> Function(Vault) call) async {
    final talking = read(vault);
    if (talking == null) {
      return const Write.failed("This device holds no account.");
    }
    try {
      final taken = await call(talking);
      reachObserved(this, const Reach.reachable());
      entryListed(this, taken);
      return const Write.idle();
    } on VaultFailure catch (failure) {
      return _failing(failure);
    } on Object catch (error) {
      return Write.failed(CallFailure.unforeseen(error));
    }
  }

  Future<Write> _asking(
    Future<void> Function(Vault) call, {
    required String entryId,
    required bool shared,
  }) async {
    final talking = read(vault);
    if (talking == null) {
      return const Write.failed("This device holds no account.");
    }
    try {
      await call(talking);
      reachObserved(this, const Reach.reachable());
      entryDelisted(this, (entryId: entryId, shared: shared));
      return const Write.idle();
    } on VaultFailure catch (failure) {
      return _failing(failure);
    } on Object catch (error) {
      return Write.failed(CallFailure.unforeseen(error));
    }
  }

  Write _failing(VaultFailure failure) {
    if (failure.problem == VaultProblem.unreachable) {
      reachObserved(this, Reach.unreachable(failure.reason));
    }
    return Write.failed(failure.reason);
  }
}
