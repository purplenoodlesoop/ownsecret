import "package:caffeine/caffeine.dart";
import "package:fast_immutable_collections/fast_immutable_collections.dart";
import "package:ownsecret/cipher/model/bytes.dart";
import "package:ownsecret/cipher/store/cipher.dart";
import "package:ownsecret/client/model/call_failure.dart";
import "package:ownsecret/client/store/connection.dart";
import "package:ownsecret/entries/model/entry.dart";
import "package:ownsecret/entries/model/holding.dart";
import "package:ownsecret/entries/model/opening.dart";
import "package:ownsecret/entries/model/sealing.dart";
import "package:ownsecret/entries/model/vault.dart";
import "package:ownsecret/entries/store/entry_cache.dart";
import "package:ownsecret/entries/store/holders.dart";
import "package:ownsecret/gen/ownsecret/v1/common.pb.dart" as pb;
import "package:ownsecret/gen/ownsecret/v1/sync.pb.dart";
import "package:ownsecret/session/model/reach.dart";
import "package:ownsecret/session/model/session.dart";
import "package:ownsecret/session/store/material.dart";
import "package:ownsecret/session/store/session.dart";
import "package:ownsecret/sync/store/watch.dart";

final entriesOpened = Event<void>();

final entriesReread = Event<void>();

final entriesSeen = Event<void>();

final accountSeenAhead = Event<void>();

final entryListed = Event<pb.Entry>();

final entryDelisted = Event<({String entryId, bool shared})>();

final invitationWaiting = Event<pb.Invitation>();

final entries = Store<Entries>.accum((ctx) {
  ctx.on(entriesOpened).drop((_) async* {
    final kept = await ctx.read(entryCache).read();
    if (kept != null && ctx.current is EntriesReading) {
      final awaited = await ctx._opened(
        kept.entries.toIList(),
        kept.invitations.toIList(),
      );
      yield (_) => awaited;
    }
    entriesReread(ctx);
  });

  ctx.on(entriesReread).restart((_) async* {
    final talking = ctx.read(vault);
    if (talking == null) {
      return;
    }
    final before = ctx.current;
    final asked = ctx.read(session).held;
    try {
      final listed = await talking.list();
      if (ctx.read(session).held != asked) {
        entriesReread(ctx);
        return;
      }
      reachObserved(ctx, const Reach.reachable());
      await ctx.materialArrived(Bytes.of(listed.sealedKeyMaterial));
      if (ctx._isBehind(listed.entries)) {
        accountSeenAhead(ctx);
        return;
      }
      await ctx
          .read(entryCache)
          .keep(
            entries: listed.entries.toIList(),
            invitations: listed.invitations.toIList(),
          );
      final awaited = await ctx._opened(
        listed.entries.toIList(),
        listed.invitations.toIList(),
      );
      yield (now) => awaited.since(before, now);
      if (ctx.current != awaited) {
        await ctx._cached(ctx.current);
      }
      entriesSeen(ctx);
    } on VaultFailure catch (failure) {
      if (failure.problem == VaultProblem.sealed) {
        return;
      }
      reachObserved(ctx, Reach.unreachable(failure.reason));
      if (ctx.current is! EntriesRead) {
        yield (_) => Entries.unread(failure.reason);
      }
    } on Object catch (error) {
      if (ctx.current is! EntriesRead) {
        yield (_) => Entries.unread(CallFailure.unforeseen(error));
      }
    }
  });

  ctx.on(syncOpened).run((_) => entriesReread(ctx));

  ctx.on(syncChanged).queue((change) async* {
    switch (change.change) {
      case WatchResponseChangeKeyMaterialWritten(:final keyMaterialWritten):
        await ctx.mintedMaterialArrived(keyMaterialWritten.keyMaterial);
      case WatchResponseChangeEntryWritten(:final entryWritten):
        entryListed(ctx, entryWritten.entry);
      case WatchResponseChangeEntryGone(:final entryGone):
        entryDelisted(ctx, (
          entryId: entryGone.entryId,
          shared: entryGone.shared,
        ));
      case WatchResponseChangeInvitationWaiting(
        invitationWaiting: final waiting,
      ):
        invitationWaiting(ctx, waiting.invitation);
      case _:
    }
  });

  ctx.on(entryListed).queue((listed) async* {
    final known = ctx.current.entry(listed.entryId, shared: listed.shared);
    if (ctx.read(session) is! SessionSignedIn ||
        known != null && known.version > listed.version.toInt()) {
      return;
    }
    final opened = await ctx._openOne(listed);
    if (opened != null && ctx._isJustMade(opened)) {
      holdersSeen(ctx, (
        entryId: opened.entryId,
        holding: Holding(
          entryKey: opened.entryKey,
          holders: const ISetConst({}),
        ),
      ));
    }
    final awaited = await ctx._keeping(
      held: [
        ...ctx._held().where(
          (entry) =>
              entry.entryId != listed.entryId || entry.shared != listed.shared,
        ),
        ?opened,
      ],
      shut: [
        ...ctx._shutBut(entryId: listed.entryId, shared: listed.shared),
        if (opened == null) listed,
      ],
      waiting: ctx._waiting().where(
        (invitation) => !listed.shared || invitation.entryId != listed.entryId,
      ),
    );
    yield (_) => awaited;
  });

  ctx.on(entryDelisted).queue((gone) async* {
    final awaited = await ctx._keeping(
      held: ctx._held().where(
        (entry) => entry.entryId != gone.entryId || entry.shared != gone.shared,
      ),
      shut: ctx._shutBut(entryId: gone.entryId, shared: gone.shared),
      waiting: ctx._waiting().where(
        (invitation) => !gone.shared || invitation.entryId != gone.entryId,
      ),
    );
    yield (_) => awaited;
  });

  ctx.on(invitationWaiting).queue((waiting) async* {
    final material = ctx.read(session).held;
    if (material == null) {
      return;
    }
    final opened = await ctx.read(cipher).openedInvitation(material, waiting);
    if (opened == null) {
      return;
    }
    final awaited = await ctx._keeping(
      held: ctx._held(),
      shut: ctx.current.shut,
      waiting: [
        ...ctx._waiting().where(
          (invitation) => invitation.entryId != opened.entryId,
        ),
        opened,
      ],
    );
    yield (_) => awaited;
  });

  ctx.on(sessionErased).queue((_) async* {
    await ctx.read(entryCache).wipe();
    yield (_) => const Entries.reading();
  });

  ctx.on(session).parallel((held) async* {
    if (held is! SessionSignedIn) {
      yield (_) => const Entries.reading();
      return;
    }
    if (ctx.current is EntriesReading) {
      entriesOpened(ctx);
    }
    for (final one in ctx.current.shut) {
      entryListed(ctx, one);
    }
    await ctx._cached(ctx.current);
  });

  if (ctx.read(session) is SessionSignedIn) {
    entriesOpened(ctx);
  }
  return const Entries.reading();
});

extension on StoreAcc<Entries> {
  bool _isBehind(Iterable<pb.Entry> listed) =>
      current is EntriesRead && (read(session).held?.isBehind(listed) ?? false);

  IList<VaultEntry> _held() => current.held;

  IList<VaultInvitation> _waiting() => current.waiting;

  bool _isJustMade(VaultEntry opened) =>
      opened.owned &&
      opened.version == VaultEntry.firstVersion &&
      current is EntriesRead &&
      current.entry(opened.entryId, shared: false) == null &&
      !current.shut.any((entry) => entry.entryId == opened.entryId);

  Iterable<pb.Entry> _shutBut({
    required String entryId,
    required bool shared,
  }) => current.shut.where(
    (entry) => entry.entryId != entryId || entry.shared != shared,
  );

  Future<Entries> _keeping({
    required Iterable<VaultEntry> held,
    required Iterable<pb.Entry> shut,
    required Iterable<VaultInvitation> waiting,
  }) async {
    final ordered = Entries.inListOrder(held);
    final arrived = Entries.inArrivalOrder(waiting);
    final kept = Entries.read(
      entries: ordered,
      invitations: arrived,
      unopened: shut.toIList(),
    );
    await _cached(kept);
    return kept;
  }

  Future<void> _cached(Entries kept) async => kept is EntriesRead
      ? await read(entryCache).keep(
          entries: _sealedNow(kept),
          invitations: kept.waiting
              .map((invitation) => invitation.sealed)
              .toIList(),
        )
      : null;

  Future<IList<pb.Entry>> _sealedNow(Entries kept) async {
    final material = read(session).held;
    final keys = read(cipher);
    return [
      ...await Future.wait(
        kept.held.map(
          (entry) async => material == null
              ? entry.sealed
              : await keys.sealedUnder(material, entry),
        ),
      ),
      ...kept.shut,
    ].toIList();
  }

  Future<Entries> _opened(
    IList<pb.Entry> sealed,
    IList<pb.Invitation> waiting,
  ) async {
    final material = read(session).held;
    return material == null
        ? const Entries.reading()
        : read(cipher).openedList(material, sealed: sealed, waiting: waiting);
  }

  Future<VaultEntry?> _openOne(pb.Entry sealed) async {
    final material = read(session).held;
    return material == null ? null : read(cipher).openedEntry(material, sealed);
  }
}
