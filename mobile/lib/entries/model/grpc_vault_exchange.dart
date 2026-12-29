import "dart:math";

import "package:ownsecret/cipher/model/bytes.dart";
import "package:ownsecret/client/model/client.dart";
import "package:ownsecret/entries/model/entry.dart";
import "package:ownsecret/entries/model/vault.dart";
import "package:ownsecret/gen/ownsecret/v1/account.pb.dart" as pb;
import "package:ownsecret/gen/ownsecret/v1/common.pb.dart" as pb;
import "package:ownsecret/gen/ownsecret/v1/share.pb.dart" as pb;

mixin GrpcVaultExchange implements Vault {
  Future<T> calling<T>(
    Future<T> Function(OwnSecretClient client) call, {
    bool settling = false,
  });

  @override
  Future<void> invite({
    required String entryId,
    required String email,
    required Bytes sealedEntryKey,
    required Bytes sealedName,
    Bytes? commitment,
    pb.SealedContacts? contacts,
  }) {
    final asked = pb.InviteShareRequest(
      idempotencyKey: VaultEntry.mintId(Random.secure()),
      entryId: entryId,
      email: email,
      sealedEntryKey: sealedEntryKey.value,
      sealedName: sealedName.value,
      shareCommitment: commitment?.value,
      contacts: contacts,
    );
    return calling(
      (client) => client.shares.inviteShare(asked, options: client.unary()),
      settling: contacts != null,
    );
  }

  @override
  Future<void> answer({required String entryId, required Bytes answer}) =>
      calling(
        (client) => client.shares.answerInvitation(
          pb.AnswerInvitationRequest(
            entryId: entryId,
            shareAnswer: answer.value,
          ),
          options: client.unary(),
        ),
      );

  @override
  Future<void> reveal({
    required String entryId,
    required String email,
    required Bytes opening,
  }) => calling(
    (client) => client.shares.revealShare(
      pb.RevealShareRequest(
        entryId: entryId,
        email: email,
        shareOpening: opening.value,
      ),
      options: client.unary(),
    ),
  );

  @override
  Future<pb.GetContactsResponse> contacts() => calling(
    (client) => client.shares.getContacts(
      pb.GetContactsRequest(),
      options: client.unary(),
    ),
  );

  @override
  Future<void> writeContacts(pb.SealedContacts contacts) => calling(
    (client) => client.shares.writeContacts(
      pb.WriteContactsRequest(contacts: contacts),
      options: client.unary(),
    ),
    settling: true,
  );

  @override
  Future<Bytes> accountKeyProof() => calling(
    (client) async => Bytes.of(
      (await client.accounts.getAccountKeyProof(
        pb.GetAccountKeyProofRequest(),
        options: client.unary(),
      )).accountKeyProof,
    ),
  );
}
