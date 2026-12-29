import "package:fixnum/fixnum.dart";
import "package:grpc/grpc.dart";
import "package:ownsecret/cipher/model/bytes.dart";
import "package:ownsecret/cipher/model/cipher.dart";
import "package:ownsecret/gen/ownsecret/v1/common.pb.dart";
import "package:ownsecret/gen/ownsecret/v1/entry.pb.dart";

import "held.dart";
import "world.dart";

extension WorldVersions on World {
  static const _notThere = GrpcError.notFound("Nothing is kept under that.");

  static const _unknownCall = GrpcError.unimplemented("No such call.");

  void _answerable() {
    if (!keepsVersions) {
      throw _unknownCall;
    }
  }

  void keepVersion(Owned held, KeepVersionRequest request) {
    _answerable();
    final row = owns(held);
    if (row.version != request.version.toInt() ||
        !Cipher.isPresentlyKept(Bytes.of(request.sealedEntryKey))) {
      throw World.overtaken;
    }
    kept.putIfAbsent(held, () => {})[row.version] = (
      sealedContent: request.sealedContent,
      sealedEntryKey: request.sealedEntryKey,
      writtenAt: row.updatedAt,
    );
  }

  void keepDeleted(Owned held, int version) {
    if (version == 0) {
      forgetVersions(held);
      return;
    }
    final row = owns(held);
    if (row.version != version || kept[held]?[version] == null) {
      throw World.overtaken;
    }
    deleted[held] = (
      version: version,
      listedAt: row.listedAt,
      deletedAt: DateTime.now().millisecondsSinceEpoch,
    );
  }

  ListVersionsResponse versionsFor(String email, String entryId) {
    _answerable();
    bool isAsked(Owned held) =>
        held.$1 == email && (entryId.isEmpty || held.$2 == entryId);
    return ListVersionsResponse(
      versions: [
        for (final MapEntry(key: held, value: versions) in kept.entries)
          if (isAsked(held))
            for (final version in versions.keys.toList().reversed)
              _shown(held, version),
      ],
      deleted: [
        for (final MapEntry(key: held, value: one) in deleted.entries)
          if (isAsked(held))
            DeletedEntry(
              entryId: held.$2,
              version: Int64(one.version),
              deletedAtMillis: Int64(one.deletedAt),
              goneAtMillis: Int64(
                one.deletedAt + World.daysKept * Duration.millisecondsPerDay,
              ),
            ),
      ],
    );
  }

  ReadVersionResponse versionAt(Owned held, int version) {
    _answerable();
    final one = kept[held]?[version] ?? (throw _notThere);
    return ReadVersionResponse(
      version: _shown(held, version),
      sealedContent: one.sealedContent,
    );
  }

  void restore(Owned held) {
    _answerable();
    if (entries.containsKey(held)) {
      return;
    }
    final gone = deleted[held] ?? (throw _notThere);
    final one = kept[held]?[gone.version] ?? (throw _notThere);
    entries[held] = FakeEntry(
      sealedEntryKey: one.sealedEntryKey,
      listedAt: gone.listedAt,
      sealedContent: one.sealedContent,
      updatedAt: one.writtenAt,
      version: gone.version,
    );
    deleted.remove(held);
    kept[held]?.remove(gone.version);
    tellEntry(held);
  }

  void forgetVersions(Owned held) {
    kept.remove(held);
    deleted.remove(held);
  }

  bool namesAllKept(String email, Iterable<ResealedEntry> named) => kept.entries
      .where((one) => one.key.$1 == email)
      .expand((one) => one.value.keys.map((at) => (one.key.$2, at)))
      .every(
        (one) => named.any(
          (entry) =>
              entry.entryId == one.$1 &&
              entry.kept.any((held) => held.version.toInt() == one.$2),
        ),
      );

  void resealVersions(String email, Iterable<ResealedEntry> named) {
    for (final held in kept.keys.where((at) => at.$1 == email).toList()) {
      final given = {
        for (final entry in named.where((one) => one.entryId == held.$2))
          for (final one in entry.kept)
            if (one.sealedEntryKey.isNotEmpty)
              one.version.toInt(): one.sealedEntryKey,
      };
      kept[held] = {
        for (final MapEntry(key: version, value: one) in kept[held]!.entries)
          if (given[version] case final List<int> key)
            version: (
              sealedContent: one.sealedContent,
              sealedEntryKey: key,
              writtenAt: one.writtenAt,
            ),
      };
    }
  }

  KeptVersion _shown(Owned held, int version) => KeptVersion(
    entryId: held.$2,
    version: Int64(version),
    writtenAtMillis: Int64(kept[held]![version]!.writtenAt),
    sealedEntryKey: kept[held]![version]!.sealedEntryKey,
  );
}
