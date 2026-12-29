import "package:fast_immutable_collections/fast_immutable_collections.dart";
import "package:fixnum/fixnum.dart";
import "package:ownsecret/cipher/model/bytes.dart";
import "package:ownsecret/cipher/model/cipher.dart";
import "package:ownsecret/cipher/model/entry_content.dart";
import "package:ownsecret/cipher/model/keys.dart";
import "package:ownsecret/entries/model/entry.dart";
import "package:ownsecret/entries/model/opening.dart";
import "package:ownsecret/entries/model/sealing.dart";
import "package:ownsecret/gen/ownsecret/v1/common.pb.dart" as pb;
import "package:ownsecret/gen/ownsecret/v1/entry.pb.dart" as pb;

extension Versions on Cipher {
  Future<({Bytes sealedContent, Bytes sealedEntryKey})> versionOf(
    KeyMaterial material,
    VaultEntry standing,
  ) async {
    final ownersAlone = EntryKey(mintKey());
    return (
      sealedContent: await sealedFor(
        entryKey: ownersAlone,
        content: standing.content,
        ownerAccountId: standing.ownerAccountId,
        entryId: standing.entryId,
        version: standing.version,
      ),
      sealedEntryKey: await keepEntryKey(
        material,
        ownersAlone,
        standing.entryId,
      ),
    );
  }

  Future<EntryContent?> openedVersion(
    KeyMaterial material,
    pb.ReadVersionResponse read, {
    required String ownerAccountId,
    required String entryId,
    required int version,
  }) async {
    final entryKey = await openOwnEntryKey(
      material,
      Bytes.of(read.version.sealedEntryKey),
      entryId,
    );
    return entryKey == null
        ? null
        : contentOf(
            entryKey,
            pb.Entry(
              entryId: entryId,
              ownerAccountId: ownerAccountId,
              version: Int64(version),
              sealedContent: read.sealedContent,
            ),
          );
  }

  Future<Map<String, IList<pb.KeptVersion>>> versionsResealed({
    required KeyMaterial standing,
    required KeyMaterial minted,
    required Iterable<pb.KeptVersion> kept,
  }) async {
    final resealed = await Future.wait(
      kept.map((one) => _versionResealed(standing, minted, one)),
    );
    return {
      for (final entryId in resealed.map((one) => one.entryId).toSet())
        entryId: resealed.where((one) => one.entryId == entryId).toIList(),
    };
  }

  Future<pb.KeptVersion> _versionResealed(
    KeyMaterial standing,
    KeyMaterial minted,
    pb.KeptVersion one,
  ) async {
    final entryKey = await openOwnEntryKey(
      standing,
      Bytes.of(one.sealedEntryKey),
      one.entryId,
    );
    return pb.KeptVersion(
      entryId: one.entryId,
      version: one.version,
      sealedEntryKey: entryKey == null
          ? null
          : (await keepEntryKey(minted, entryKey, one.entryId)).value,
    );
  }
}
