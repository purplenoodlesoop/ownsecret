import "dart:async";

import "package:caffeine/caffeine.dart";
import "package:fast_immutable_collections/fast_immutable_collections.dart";
import "package:ownsecret/entries/store/entry_place.dart";
import "package:ownsecret/entries/store/kept_database.dart";
import "package:ownsecret/gen/ownsecret/v1/common.pb.dart" as pb;
import "package:ownsecret/gen/ownsecret/v1/entry.pb.dart" as pb;

abstract interface class EntryCache {
  Future<pb.ListEntriesResponse?> read();

  Future<void> keep({
    required FutureOr<IList<pb.Entry>> entries,
    required IList<pb.Invitation> invitations,
  });

  Future<void> wipe();

  Future<void> close();
}

final class KeptEntryCache implements EntryCache {
  KeptEntryCache(this._database);

  factory KeptEntryCache.onDevice() =>
      KeptEntryCache(const EntryPlace().kept());

  final KeptDatabase _database;

  @override
  Future<pb.ListEntriesResponse?> read() => _database.kept();

  @override
  Future<void> keep({
    required FutureOr<IList<pb.Entry>> entries,
    required IList<pb.Invitation> invitations,
  }) => _database.keep(entries: entries, invitations: invitations);

  @override
  Future<void> wipe() => _database.forget();

  @override
  Future<void> close() => _database.close();
}

final entryCache = Store<EntryCache>.accum((ctx) {
  final cache = KeptEntryCache.onDevice();
  ctx.on(ctx.dispose).parallel((_) async* {
    await cache.close();
  });
  return cache;
});
