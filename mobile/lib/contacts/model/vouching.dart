import "package:fast_immutable_collections/fast_immutable_collections.dart";
import "package:ownsecret/cipher/model/bytes.dart";
import "package:ownsecret/cipher/model/cipher.dart";
import "package:ownsecret/cipher/model/keys.dart";
import "package:ownsecret/contacts/model/contacts.dart";
import "package:ownsecret/contacts/model/refusal.dart";
import "package:ownsecret/entries/model/sealing.dart";
import "package:ownsecret/gen/ownsecret/v1/common.pb.dart" as pb;

extension Vouching on Cipher {
  Future<bool> provenOwn(KeyMaterial material, Bytes proof) async =>
      provesAccountKey(
        identityKey: material.recovery.signingKey,
        accountKey: await accountKeyOf(material),
        proof: proof,
      );

  Future<bool> vouchedFor(
    Contacts contacts,
    String entryId,
    pb.Recipient recipient,
  ) async {
    final remembered = contacts.rememberedFor(entryId, recipient.email);
    final identityKey = Bytes.of(recipient.identityKey);
    return remembered == null ||
        remembered.admits(await identified(identityKey)) &&
            await provesAccountKey(
              identityKey: identityKey,
              accountKey: Bytes.of(recipient.accountKey),
              proof: Bytes.of(recipient.accountKeyProof),
            );
  }

  Future<IList<pb.SealedEntryKey>> vouchedKeysFor({
    required Contacts contacts,
    required String entryId,
    required String ownEmail,
    required KeyMaterial own,
    required Iterable<pb.Recipient> recipients,
    required EntryKey entryKey,
    bool moving = false,
  }) async {
    if (!own.isFormer &&
        !moving &&
        recipients.any(
          (one) => contacts.rememberedFor(entryId, one.email) == null,
        )) {
      throw const ShareRefusal.stranger();
    }
    final vouched = await Future.wait(
      recipients.map((one) => vouchedFor(contacts, entryId, one)),
    );
    if (vouched.contains(false)) {
      throw const ShareRefusal.keyChanged();
    }
    return sealedKeysFor(
      entryId: entryId,
      ownEmail: ownEmail,
      own: own,
      recipients: recipients,
      entryKey: entryKey,
    );
  }

  Future<Contacts> recognising(
    Contacts contacts,
    Iterable<pb.Recipient> recipients,
  ) async => contacts.recognisingAll(await identitiesOf(recipients));

  Future<IList<Shown>> identitiesOf(Iterable<pb.Recipient> recipients) async =>
      IList(
        await Future.wait(
          recipients.map(
            (one) async => (
              email: one.email,
              identity: await identified(Bytes.of(one.identityKey)),
            ),
          ),
        ),
      );
}
