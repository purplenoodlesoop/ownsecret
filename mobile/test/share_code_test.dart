import "package:flutter_test/flutter_test.dart";
import "package:ownsecret/cipher/model/bytes.dart";
import "package:ownsecret/cipher/model/cipher.dart";
import "package:ownsecret/cipher/model/identified.dart";
import "package:ownsecret/lattice/model/lattice_library.dart";

void main() {
  const cipher = Cipher(LatticeLibrary());

  group("the digits an owner and the user it first invites reach", () {
    test("differ when any part does", () async {
      final owner = cipher.mintKey();
      final invitee = cipher.mintKey();
      final opening = cipher.mintOpening();
      final answer = cipher.mintAnswer();
      Future<String> of({Bytes? o, Bytes? p, Bytes? i, Bytes? a}) =>
          cipher.shareDigitsOf(
            owner: Identified(classical: o ?? owner),
            opening: p ?? opening,
            invited: Identified(classical: i ?? invitee),
            answer: a ?? answer,
          );
      final one = await of();
      expect(one.length, Cipher.codeDigits);
      expect(await of(o: cipher.mintKey()), isNot(one));
      expect(await of(p: cipher.mintOpening()), isNot(one));
      expect(await of(i: cipher.mintKey()), isNot(one));
      expect(await of(a: cipher.mintAnswer()), isNot(one));
    });

    test("an opening opens its own commitment and no other", () async {
      final opening = cipher.mintOpening();
      final commitment = await cipher.shareCommitmentOf(
        opening,
        formerly: false,
      );
      expect(await cipher.opens(opening, commitment), isTrue);
      expect(await cipher.opens(cipher.mintOpening(), commitment), isFalse);
      expect(
        await cipher.opens(Bytes.of(opening.value.sublist(1)), commitment),
        isFalse,
      );
    });
  });
}
