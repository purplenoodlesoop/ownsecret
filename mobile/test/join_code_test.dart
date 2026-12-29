import "dart:convert";

import "package:flutter_test/flutter_test.dart";
import "package:ownsecret/cipher/model/bytes.dart";
import "package:ownsecret/cipher/model/cipher.dart";
import "package:ownsecret/lattice/model/lattice_library.dart";

import "fake/vectors.dart";

void main() {
  const cipher = Cipher(LatticeLibrary());

  Bytes transcriptOf(List<String> line) {
    final [name, sealing, signing, opening, offer, commitment, _] = line;
    return cipher.joinTranscript(
      offering: cipher.joinOffering(
        name: name.plain,
        sealingKey: sealing.unhex,
        signingKey: signing.unhex,
        commitment: commitment.unhex,
      ),
      accountOffer: offer.unhex,
      opening: opening.unhex,
    );
  }

  group("the digits two devices reach between them", () {
    test("are the ones the file says, which the server is held to", () async {
      final held = "join-code.txt".vectors;
      expect(held, isNotEmpty);
      for (final line in held) {
        expect(
          await cipher.digitsOf(transcriptOf(line)),
          line.last,
          reason: line.first,
        );
      }
    });

    test("are made from the commitment the file says", () async {
      final held = "join-code.txt".vectors;
      for (final line in held) {
        expect(
          (await cipher.joinCommitmentOf(line[3].unhex)).value.hex,
          line[5].plain,
          reason: line.first,
        );
      }
    });

    test("are six digits, whatever the two devices put in", () async {
      final code = await cipher.digitsOf(
        cipher.joinTranscript(
          offering: Bytes.of(utf8.encode("what the asking device put in")),
          accountOffer: Bytes.of(utf8.encode("the account's part")),
          opening: Bytes.of(utf8.encode("what it opened")),
        ),
      );
      expect(code.length, Cipher.codeDigits);
      expect(int.tryParse(code), isNotNull);
    });

    test("differ when either part does", () async {
      final offering = Bytes.of(utf8.encode("what the asking device put in"));
      final one = await cipher.digitsOf(
        cipher.joinTranscript(
          offering: offering,
          accountOffer: Bytes.of(utf8.encode("the account's part")),
          opening: Bytes.of(utf8.encode("what it opened")),
        ),
      );
      final otherOffer = await cipher.digitsOf(
        cipher.joinTranscript(
          offering: offering,
          accountOffer: Bytes.of(utf8.encode("a part the server put there")),
          opening: Bytes.of(utf8.encode("what it opened")),
        ),
      );
      final otherOpening = await cipher.digitsOf(
        cipher.joinTranscript(
          offering: offering,
          accountOffer: Bytes.of(utf8.encode("the account's part")),
          opening: Bytes.of(utf8.encode("an opening the server put there")),
        ),
      );
      expect(one, isNot(otherOffer));
      expect(one, isNot(otherOpening));
    });

    test("an opening opens its own commitment and no other", () async {
      final opening = cipher.mintOpening();
      final other = cipher.mintOpening();
      expect(opening.length, Cipher.openingLength);
      expect(
        await cipher.joinCommitmentOf(opening),
        await cipher.joinCommitmentOf(opening),
      );
      expect(
        await cipher.joinCommitmentOf(other),
        isNot(await cipher.joinCommitmentOf(opening)),
      );
    });
  });

  group("the bytes a recovery is signed over", () {
    test("are the ones the file says, which the server verifies against", () {
      final held = "recovery-message.txt".vectors;
      expect(held, isNotEmpty);
      for (final line in held) {
        final [challenge, sealing, signing, message] = line;
        expect(
          cipher
              .recoveryMessage(
                challenge: challenge.plain,
                sealingKey: sealing.unhex,
                signingKey: signing.unhex,
              )
              .value
              .hex,
          message,
          reason: challenge,
        );
      }
    });
  });
}
