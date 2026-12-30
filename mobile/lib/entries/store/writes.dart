import "dart:async";

import "package:caffeine/caffeine.dart";
import "package:fast_immutable_collections/fast_immutable_collections.dart";
import "package:ownsecret/cipher/model/bytes.dart";
import "package:ownsecret/cipher/model/cipher.dart";
import "package:ownsecret/cipher/model/entry_content.dart";
import "package:ownsecret/cipher/store/cipher.dart";
import "package:ownsecret/client/model/call_failure.dart";
import "package:ownsecret/entries/model/entry.dart";
import "package:ownsecret/entries/model/holding.dart";
import "package:ownsecret/entries/model/sealing.dart";
import "package:ownsecret/entries/model/vault.dart";
import "package:ownsecret/entries/model/write.dart";
import "package:ownsecret/entries/store/entries.dart";
import "package:ownsecret/entries/store/holders.dart";
import "package:ownsecret/entries/store/resealing.dart";
import "package:ownsecret/entries/store/rewriting.dart";
import "package:ownsecret/finishing/model/side_by_side.dart";
import "package:ownsecret/finishing/store/finishing.dart";
import "package:ownsecret/gen/ownsecret/v1/common.pb.dart" as pb;
import "package:ownsecret/gen/ownsecret/v1/sync.pb.dart";
import "package:ownsecret/session/model/reach.dart";
import "package:ownsecret/session/store/session.dart";
import "package:ownsecret/sync/store/watch.dart";
import "package:ownsecret/undo/store/keeping.dart";

typedef EntrySave = ({String entryId, EntryContent content});

final entrySaved = Event<EntrySave>();

final entriesSaved = Event<IList<EntrySave>>();

final entryKept = Event<EntrySave>();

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

  ctx.on(entrySaved).run((asked) {
    final standing = ctx._standing(asked.entryId);
    ctx._working(() => ctx._saving(asked, standing));
  });

  ctx.on(entriesSaved).run((asked) {
    final standing = IMap.fromEntries(
      asked.map((one) => MapEntry(one.entryId, ctx._standing(one.entryId))),
    );
    ctx._working(() => ctx._savingAll(asked, standing));
  });

  ctx.on(entryDeleted).run((entryId) {
    final standing = ctx._standing(entryId);
    ctx._working(
      () => ctx._asking(
        (hands) => ctx._erasing(hands, entryId, standing),
        entryId: entryId,
        shared: false,
      ),
    );
  });

  ctx
      .on(shareDropped)
      .run(
        (entryId) => ctx._working(
          () => ctx._asking(
            (hands) => hands.vault.drop(entryId),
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
  void _working(Future<Write> Function() act) {
    final done = Completer<Write>();
    _writeQueued(this, () async* {
      yield (_) => const Write.working();
      done.complete(act());
      final awaited = await done.future;
      yield (_) => awaited;
    });
    unawaited(finishingOff(() => done.future));
  }

  VaultEntry? _standing(String entryId) =>
      read(entries).entry(entryId, shared: false);

  VaultEntry? _standingNow(String entryId, VaultEntry? before) =>
      read(entries) is EntriesRead ? _standing(entryId) : before;

  Future<Write> _saving(EntrySave asked, VaultEntry? before) => _guarded(
    "the server said that the entry was saved. Look at it, and save it again "
    "if it is as it was",
    (hands) => _keeping(hands, asked, before),
  );

  Future<Write> _savingAll(
    IList<EntrySave> asked,
    IMap<String, VaultEntry?> before,
  ) async {
    final kept = <String>{};
    final reasons = <String>[];
    await asked.eachOf((one) async {
      final done = await _guarded(
        "the server said that they were saved",
        (hands) => _keeping(hands, one, before[one.entryId]),
      );
      if (done case WriteFailed(:final reason)) {
        reasons.add(reason);
        return atHand != null && reason != CallFailure.unreachableReason;
      }
      kept.add(one.entryId);
      return true;
    });
    return Write.listed(
      saved: kept.length,
      unsaved: asked
          .map((one) => one.entryId)
          .where((entryId) => !kept.contains(entryId))
          .toISet(),
      reason: reasons.lastOrNull ?? "",
    );
  }

  Future<void> _keeping(
    AtHand hands,
    EntrySave asked,
    VaultEntry? before,
  ) async {
    final standing = _standingNow(asked.entryId, before);
    final written = standing == null
        ? await _creating(hands, asked)
        : await rewriting(
            standing,
            (now) => resealed(
              hands.vault,
              hands.session,
              now,
              asked.content,
              alongside: now.content == asked.content
                  ? null
                  : keepingVersion(hands.vault, hands.session.material, now),
            ),
          );
    entryListed(this, written);
    entryKept(this, asked);
  }

  Future<pb.Entry> _creating(AtHand hands, EntrySave asked) async {
    final (session: held, vault: talking) = hands;
    final (:entryId, :content) = asked;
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

  Future<void> _erasing(AtHand hands, String entryId, VaultEntry? before) {
    final talking = hands.vault;
    final standing = _standingNow(entryId, before);
    if (standing == null) {
      return talking.erase(entryId);
    }
    return rewriting(
      standing,
      (now) async => talking.erase(
        entryId,
        keptVersion: await keepingVersion(talking, hands.session.material, now)
            ? now.version
            : 0,
      ),
    );
  }

  Future<Write> _taking(Future<pb.Entry> Function(Vault) call) => _guarded(
    "the server said that the entry was taken in. Look whether it is there",
    (hands) async => entryListed(this, await call(hands.vault)),
  );

  Future<Write> _asking(
    Future<void> Function(AtHand) call, {
    required String entryId,
    required bool shared,
  }) => _guarded(
    "the server said that the entry was removed. Look whether it is gone",
    (hands) async {
      await call(hands);
      entryDelisted(this, (entryId: entryId, shared: shared));
    },
  );

  Future<Write> _guarded(
    String done,
    Future<void> Function(AtHand hands) act,
  ) async {
    final hands = atHand;
    if (hands == null) {
      return Write.failed(unheld(done));
    }
    try {
      await act(hands);
      reachObserved(this, const Reach.reachable());
      return const Write.idle();
    } on VaultFailure catch (failure) {
      if (failure.problem == VaultProblem.unreachable) {
        reachObserved(this, Reach.unreachable(failure.reason));
      }
      return Write.failed(
        failure.problem == VaultProblem.sealed ? unheld(done) : failure.reason,
      );
    } on Object catch (error) {
      return Write.failed(CallFailure.unforeseen(error));
    }
  }
}
