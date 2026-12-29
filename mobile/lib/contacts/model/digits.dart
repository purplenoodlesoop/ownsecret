import "package:fast_immutable_collections/fast_immutable_collections.dart";
import "package:ownsecret/cipher/model/bytes.dart";
import "package:ownsecret/cipher/model/cipher.dart";
import "package:ownsecret/cipher/model/identified.dart";
import "package:ownsecret/contacts/model/contacts.dart";
import "package:ownsecret/entries/model/entry.dart";
import "package:ownsecret/gen/ownsecret/v1/common.pb.dart" as pb;

extension Digits on Cipher {
  Future<IMap<String, String>> invitationDigitsOf({
    required Identified own,
    required Contacts contacts,
    required Iterable<VaultInvitation> waiting,
  }) async => IMap.fromEntries(
    (await Future.wait(
      waiting.map((one) async {
        final taken = contacts.takenFor(one.entryId, one.commitment);
        if (one.commitment.length == 0 ||
            taken == null ||
            !await opens(one.opening, taken.commitment)) {
          return null;
        }
        return MapEntry(
          one.entryId,
          await shareDigitsOf(
            owner: taken.owner,
            opening: one.opening,
            invited: own,
            answer: taken.answer,
          ),
        );
      }),
    )).nonNulls,
  );

  Future<IMap<String, String>> recipientDigitsOf({
    required Identified own,
    required Contacts contacts,
    required String entryId,
    required Iterable<pb.Recipient> recipients,
  }) async => IMap.fromEntries(
    (await Future.wait(
      recipients.map((one) async {
        final sent = contacts.sentFor(entryId, one.email);
        if (one.accepted || one.shareAnswer.isEmpty || sent == null) {
          return null;
        }
        return MapEntry(
          one.email.toLowerCase(),
          await shareDigitsOf(
            owner: own,
            opening: sent.opening,
            invited: sent.identity,
            answer: Bytes.of(one.shareAnswer),
          ),
        );
      }),
    )).nonNulls,
  );
}
