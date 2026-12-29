import "dart:convert";
import "dart:typed_data";

import "package:flutter_test/flutter_test.dart";
import "package:ownsecret/cipher/model/bytes.dart";
import "package:ownsecret/cipher/model/cipher.dart";
import "package:ownsecret/cipher/model/keys.dart";
import "package:ownsecret/cipher/model/purpose.dart";
import "package:ownsecret/lattice/model/lattice_library.dart";

import "fake/former_sealing.dart";

void main() {
  const cipher = Cipher(LatticeLibrary());
  const purpose = Purpose.entryKey("one");

  group("a key nothing can be sealed to", () {
    final smallOrder = <String, Bytes>{
      "zero": Bytes(Uint8List(Cipher.keyLength)),
      "one": Bytes(Uint8List(Cipher.keyLength)..[0] = 1),
      "a point of order eight": Bytes.of(
        base64Decode("4Ot6fDtBuK4WVuP68Z/EatoJjeucMrH9hmIFFl9JuAA="),
      ),
    };

    for (final named in smallOrder.keys) {
      test("is refused rather than sealed to, for $named", () async {
        final other = await cipher.sealingKeyOf(cipher.mintKey());
        await expectLater(
          cipher.sealTo(
            Bytes.of([...smallOrder[named]!.value, ...other.lattice.value]),
            cipher.mintKey(),
            purpose,
          ),
          throwsA(isA<UnsealableKey>()),
        );
        await expectLater(
          cipher.sealFormerly(smallOrder[named]!, cipher.mintKey()),
          throwsA(isA<UnsealableKey>()),
        );
      });
    }

    test("is refused when it is one half or none", () async {
      final whole = await cipher.sealingKeyOf(cipher.mintKey());
      for (final key in [
        Bytes.of(const [1, 2, 3]),
        whole.classical,
        whole.lattice,
        Bytes.of([...whole.classical.value, ...List.filled(1184, 0xff)]),
      ]) {
        await expectLater(
          cipher.sealTo(key, cipher.mintKey(), purpose),
          throwsA(isA<UnsealableKey>()),
        );
      }
    });
  });

  group("what a seal is bound to", () {
    test("is the key it was made for and what it is for", () async {
      final mine = cipher.mintKey();
      final secret = cipher.mintKey();
      final sealed = await cipher.sealTo(
        await cipher.sealingKeyOf(mine),
        secret,
        purpose,
      );
      expect(await cipher.openSealed(mine, sealed, purpose), secret);
      expect(
        await cipher.openSealed(cipher.mintKey(), sealed, purpose),
        isNull,
      );
      for (final other in const [
        Purpose.entryKey("two"),
        Purpose.exportKey("one"),
        Purpose.keyMaterial(),
      ]) {
        expect(await cipher.openSealed(mine, sealed, other), isNull);
      }
    });

    test("is both ciphertexts, each byte of them", () async {
      final mine = cipher.mintKey();
      final sealed = await cipher.sealTo(
        await cipher.sealingKeyOf(mine),
        cipher.mintKey(),
        purpose,
      );
      for (final at in [0, 1, 32, 33, 1120, 1121, sealed.length - 1]) {
        final changed = sealed.value..[at] ^= 1;
        expect(
          await cipher.openSealed(mine, Bytes(changed), purpose),
          isNull,
          reason: "byte $at",
        );
      }
    });

    test("may be missing, and a seal of that older kind still opens", () async {
      final mine = cipher.mintKey();
      final secret = cipher.mintKey();
      final sealed = await (await cipher.formerKeyOf(mine))
          .sealedAsBefore(secret);
      expect(await cipher.openFormerly(mine, sealed), secret);
      expect(await cipher.openFormerly(cipher.mintKey(), sealed), isNull);
      expect(await cipher.openSealed(mine, sealed, purpose), isNull);
    });
  });

  group("an entry's key that was only ever sealed in the present form", () {
    test("is sealed to nobody in the former one", () async {
      final former = await cipher.formerKeyOf(cipher.mintKey());
      final entryKey = EntryKey(cipher.mintKey());
      expect(
        () => cipher.sealEntryKey(former, entryKey, "one"),
        throwsA(isA<NotMoved>()),
      );
      expect(
        () => cipher.sealEntryName(former, entryKey, "one", "Mail"),
        throwsA(isA<NotMoved>()),
      );
    });
  });
}
