import "dart:async";

import "package:drift/drift.dart";
import "package:fast_immutable_collections/fast_immutable_collections.dart";
import "package:flutter/foundation.dart" show listEquals;
import "package:ownsecret/gen/ownsecret/v1/common.pb.dart" as pb;
import "package:ownsecret/gen/ownsecret/v1/entry.pb.dart" as pb;

part "kept_database.g.dart";

@DriftDatabase(include: {"kept.drift"})
final class KeptDatabase extends _$KeptDatabase {
  KeptDatabase(super.e, {required this.formerly});

  final FormerlyKept formerly;

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (migrator) => migrator.createAll(),
    beforeOpen: (details) async {
      if (details.wasCreated) {
        await _adoptFormer();
      }
    },
  );

  Future<pb.ListEntriesResponse?> kept() => transaction(() async {
    if (!await listKept().getSingle()) {
      return null;
    }
    return pb.ListEntriesResponse(
      entries: (await sealedEntries().get()).map(pb.Entry.fromBuffer),
      invitations: (await sealedInvitations().get()).map(
        pb.Invitation.fromBuffer,
      ),
    );
  });

  Future<void> keep({
    required FutureOr<IList<pb.Entry>> entries,
    required IList<pb.Invitation> invitations,
  }) => transaction(() async {
    final wanted = await entries;
    await markKept();
    await _settled(
      wanted.map((one) => one.writeToBuffer()).toIList(),
      await sealedEntries().get(),
      keepEntry,
    );
    await forgetEntriesFrom(wanted.length);
    await _settled(
      invitations.map((one) => one.writeToBuffer()).toIList(),
      await sealedInvitations().get(),
      keepInvitation,
    );
    await forgetInvitationsFrom(invitations.length);
  });

  static Future<void> _settled(
    IList<Uint8List> wanted,
    List<Uint8List> held,
    Future<int> Function(int position, Uint8List sealed) keep,
  ) => Future.wait(
    wanted.indexed
        .where(
          (row) => row.$1 >= held.length || !listEquals(held[row.$1], row.$2),
        )
        .map((row) => keep(row.$1, row.$2)),
  );

  Future<void> forget() => transaction(_forgetAll);

  Future<void> _forgetAll() async {
    await forgetLists();
    await forgetEntries();
    await forgetInvitations();
  }

  Future<void> _adoptFormer() async {
    final former = await formerly.read();
    if (former != null) {
      await keep(
        entries: former.entries.toIList(),
        invitations: former.invitations.toIList(),
      );
    }
    await formerly.remove();
  }
}

abstract interface class FormerlyKept {
  Future<pb.ListEntriesResponse?> read();

  Future<void> remove();
}

final class NothingFormerly implements FormerlyKept {
  const NothingFormerly();

  @override
  Future<pb.ListEntriesResponse?> read() async => null;

  @override
  Future<void> remove() async {}
}
