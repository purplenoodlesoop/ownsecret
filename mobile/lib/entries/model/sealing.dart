import "package:fast_immutable_collections/fast_immutable_collections.dart";
import "package:ownsecret/cipher/model/bytes.dart";
import "package:ownsecret/cipher/model/cipher.dart";
import "package:ownsecret/cipher/model/entry_content.dart";
import "package:ownsecret/cipher/model/keys.dart";
import "package:ownsecret/entries/model/entry.dart";
import "package:ownsecret/gen/ownsecret/v1/common.pb.dart" as pb;

extension EntrySealing on Cipher {
  Future<pb.Entry> sealedUnder(KeyMaterial material, VaultEntry entry) async =>
      entry.keyCount == material.count
      ? entry.sealed
      : entry
            .copyWith(
              sealedEntryKey: entry.shared
                  ? await sealEntryKey(
                      await accountKeyOf(material),
                      entry.entryKey,
                      entry.entryId,
                    )
                  : await keepEntryKey(material, entry.entryKey, entry.entryId),
            )
            .sealed;

  EntryKey entryKeyAfter(
    EntryKey standing, {
    required KeyMaterial material,
    required Iterable<pb.Recipient> recipients,
  }) => EntryKey(
    mintKey(),
    isFormer:
        material.isFormer ||
        standing.isFormer &&
            recipients.any((one) => Bytes.of(one.accountKey).isFormerKey),
  );

  Future<Bytes> sealedFor({
    required EntryKey entryKey,
    required EntryContent content,
    required String ownerAccountId,
    required String entryId,
    required int version,
  }) => sealEntry(
    entryKey.key,
    content,
    boundTo: entrySealBinding(
      accountId: ownerAccountId,
      entryId: entryId,
      version: version,
      formerly: entryKey.isFormer,
    ),
  );

  Future<pb.SealedEntryKey> _sealedKeyFor(
    String email,
    Bytes accountKey,
    EntryKey entryKey,
    String entryId,
  ) async => pb.SealedEntryKey(
    email: email,
    sealedEntryKey: (await sealEntryKey(accountKey, entryKey, entryId)).value,
  );

  Future<IList<pb.SealedEntryKey>> sealedKeysFor({
    required String entryId,
    required String ownEmail,
    required KeyMaterial own,
    required Iterable<pb.Recipient> recipients,
    required EntryKey entryKey,
  }) async => IList(
    await Future.wait([
      Future(
        () async => pb.SealedEntryKey(
          email: ownEmail,
          sealedEntryKey: (await keepEntryKey(own, entryKey, entryId)).value,
        ),
      ),
      ...recipients.map(
        (recipient) => _sealedKeyFor(
          recipient.email,
          Bytes.of(recipient.accountKey),
          entryKey,
          entryId,
        ),
      ),
    ]),
  );
}
