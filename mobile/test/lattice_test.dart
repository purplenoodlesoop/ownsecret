import "package:flutter_test/flutter_test.dart";
import "package:ownsecret/cipher/model/bytes.dart";
import "package:ownsecret/lattice/model/lattice_library.dart";

import "fake/vectors.dart";

void main() {
  const lattice = LatticeLibrary();
  final zeros = Bytes.of(List.filled(32, 0));

  test("ML-KEM-768 gives what NIST and Wycheproof have", () async {
    for (final line in "ml-kem-768.txt".vectors) {
      final fields = line.skip(1).map((one) => one.unhex).toList();
      switch (line.first) {
        case "key":
          expect(await lattice.kemKeyOf(fields[0]), fields[1]);
        case "encapsulate":
          expect(await lattice.encapsulatedWith(fields[1], fields[0]), (
            ciphertext: fields[2],
            secret: fields[3],
          ));
        case "no-key":
          expect(await lattice.encapsulated(fields[0]), null);
        case "open":
          expect(await lattice.decapsulated(fields[0], fields[1]), fields[2]);
      }
    }
  });

  test("ML-DSA-65 gives what NIST and Wycheproof have", () async {
    for (final line in "ml-dsa-65.txt".vectors) {
      switch (line) {
        case ["key", final seed, final key]:
          expect(await lattice.signingKeyOf(seed.unhex), key.unhex);
        case [
          "sign",
          final seed,
          final message,
          final context,
          final signature,
        ]:
          expect(
            await lattice.signedWith(
              zeros,
              seed.unhex,
              message.unhex,
              context.unhex,
            ),
            signature.unhex,
          );
        case [
          "verify",
          final answer,
          final key,
          final message,
          final context,
          final signature,
        ]:
          expect(
            await lattice.verifiesIn(
              context.unhex,
              key.unhex,
              message.unhex,
              signature.unhex,
            ),
            answer == "yes",
          );
      }
    }
  });
}
