import "dart:convert";

import "package:fast_immutable_collections/fast_immutable_collections.dart";
import "package:fixnum/fixnum.dart";
import "package:flutter_test/flutter_test.dart";
import "package:ownsecret/cipher/model/bytes.dart";
import "package:ownsecret/cipher/model/cipher.dart";
import "package:ownsecret/cipher/model/identified.dart";
import "package:ownsecret/cipher/model/keys.dart";
import "package:ownsecret/contacts/model/contacts.dart";
import "package:ownsecret/contacts/model/contacts_sealing.dart";
import "package:ownsecret/contacts/model/digits.dart";
import "package:ownsecret/contacts/model/exchange.dart";
import "package:ownsecret/gen/ownsecret/v1/common.pb.dart" as pb;
import "package:ownsecret/gen/ownsecret/v1/share.pb.dart" as pb;
import "package:ownsecret/lattice/model/lattice_library.dart";

import "fake/fixtures.dart";

void main() {
  const cipher = Cipher(LatticeLibrary());

  final held = Contacts.startingFrom(const ["Bob@Example.org", "carl@x.org"])
      .knowing(
        "bob@example.org",
        Identified(classical: Bytes.of(List.filled(32, 7))),
      )
      .sending(
        Sent(
          entryId: "one",
          email: "carl@x.org",
          identityKey: Bytes.of(List.filled(32, 8)),
          opening: Bytes.of(List.filled(32, 9)),
        ),
      );

  group("the addresses suggested", () {
    test("are every one invited that holds what is typed, and no other", () {
      expect(held.suggestionsFor("B"), ["bob@example.org"]);
      expect(held.suggestionsFor(" .ORG"), ["bob@example.org", "carl@x.org"]);
      expect(held.suggestionsFor("dave"), isEmpty);
      expect(held.suggestionsFor(""), isEmpty);
    });
  });

  group("the record", () {
    test("comes back as it went, in the form it is sealed in", () {
      final decoded = jsonDecode(jsonEncode(held.toJson()));
      expect(Contacts.fromJson(decoded as Map<String, Object?>), held);
    });

    test("only remembers a key it did not hold already", () {
      final again = held.knowing(
        "BOB@example.org",
        Identified(classical: Bytes.of(List.filled(32, 1))),
      );
      expect(again, held);
      expect(
        held.knownAs("bob@example.org"),
        Identified(classical: Bytes.of(List.filled(32, 7))),
      );
      expect(
        held.rememberedFor("one", "carl@x.org"),
        Identified(classical: Bytes.of(List.filled(32, 8))),
      );
      expect(held.unanswered.single.email, "carl@x.org");
    });

    test("follows somebody to keys of both kinds, and never back", () {
      final classical = Bytes.of(List.filled(32, 7));
      final moved = Identified(
        classical: classical,
        fingerprint: Bytes.of(List.filled(32, 3)),
      );
      final after = held.recognising("Bob@example.org", moved);
      expect(after.knownAs("bob@example.org"), moved);
      expect(moved.admits(Identified(classical: classical)), isFalse);
      expect(
        moved.admits(moved.copyWith(fingerprint: Bytes.of(List.filled(32, 4)))),
        isFalse,
      );
      expect(
        held.recognising(
          "bob@example.org",
          moved.copyWith(classical: Bytes.of(List.filled(32, 6))),
        ),
        held,
      );
      final decoded = jsonDecode(jsonEncode(after.toJson()));
      expect(Contacts.fromJson(decoded as Map<String, Object?>), after);
    });

    test("opens only for the account and version it was sealed for", () async {
      final material = KeyMaterial(
        seed: cipher.mintKey(),
        recovery: AccountIdentity(
          signingKey: cipher.mintKey(),
          sealingKey: cipher.mintKey(),
        ),
        count: 1,
        proof: Bytes.of(List.filled(64, 0)),
      );
      final sealed = await cipher.sealedContacts(
        material: material,
        accountId: "account-1",
        record: ContactsRecord(contacts: held, version: 3),
      );
      Future<ContactsRecord?> opened(String accountId, pb.SealedContacts box) =>
          cipher.openedContacts(
            material: material,
            accountId: accountId,
            held: pb.GetContactsResponse(contacts: box),
          );
      expect((await opened("account-1", sealed))?.contacts, held);
      expect(await opened("account-2", sealed), isNull);
      expect(
        await opened(
          "account-1",
          pb.SealedContacts(version: Int64(4), sealed: sealed.sealed),
        ),
        isNull,
      );
    });
  });

  group("the digits on an invitation", () {
    test("are there only where the opening opens the commitment", () async {
      final opening = cipher.mintOpening();
      final commitment = await cipher.shareCommitmentOf(
        opening,
        formerly: true,
      );
      final mine = cipher.mintKey();
      final taken = Taken(
        entryId: "one",
        fromEmail: "ann@example.org",
        ownerIdentityKey: cipher.mintKey(),
        commitment: commitment,
        answer: cipher.mintAnswer(),
      );
      final record = Contacts.empty.taking(taken);
      Future<IMap<String, String>> shown(Bytes opened) =>
          cipher.invitationDigitsOf(
            own: Identified(classical: mine),
            contacts: record,
            waiting: [
              Fixture.invitation(entryId: "one")
                  .copyWith(commitment: commitment, opening: opened),
            ],
          );
      expect(
        (await shown(opening))["one"],
        await cipher.shareDigitsOf(
          owner: taken.owner,
          opening: opening,
          invited: Identified(classical: mine),
          answer: taken.answer,
        ),
      );
      expect(await shown(cipher.mintOpening()), isEmpty);
      expect(await shown(Bytes.of(const [])), isEmpty);
    });
  });
}
