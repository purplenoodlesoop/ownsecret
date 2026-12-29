import "dart:math";

import "package:flutter_test/flutter_test.dart";
import "package:ownsecret/cipher/model/bytes.dart";
import "package:ownsecret/cipher/model/cipher.dart";
import "package:ownsecret/cipher/model/keys.dart";
import "package:ownsecret/cipher/model/purpose.dart";
import "package:ownsecret/lattice/model/lattice_library.dart";
import "package:ownsecret/phrase/model/recovery_phrase.dart";

void main() {
  const cipher = Cipher(LatticeLibrary());

  group("key material", () {
    test("wrapped to a device key opens with that key and no other", () async {
      final mine = await cipher.mintDeviceSecrets();
      final theirs = await cipher.mintDeviceSecrets();
      final material = cipher.mintKey();
      final sealed = await cipher.sealTo(
        mine.sealingKey!,
        material,
        const Purpose.keyMaterial(),
      );
      expect(
        await cipher.openSealed(
          mine.sealingSeed!,
          sealed,
          const Purpose.keyMaterial(),
        ),
        material,
      );
      expect(
        await cipher.openSealed(
          theirs.sealingSeed!,
          sealed,
          const Purpose.keyMaterial(),
        ),
        isNull,
      );
    });

    test("sealed to a recovery identity opens with the phrase", () async {
      final phrase = RecoveryPhrase.mint(Random(29));
      final secrets = await cipher.accountSecretsOf(phrase);
      final other = await cipher.accountSecretsOf(
        RecoveryPhrase.mint(Random(31)),
      );
      final material = cipher.mintKey();
      final sealed = await cipher.sealTo(
        secrets.identity.sealingKey,
        material,
        const Purpose.keyMaterial(),
      );
      expect(
        await cipher.openSealed(
          secrets.sealingSeed,
          sealed,
          const Purpose.keyMaterial(),
        ),
        material,
      );
      expect(
        await cipher.openSealed(
          other.sealingSeed,
          sealed,
          const Purpose.keyMaterial(),
        ),
        isNull,
      );
    });

    test("wrapped under a symmetric key opens with that key alone", () async {
      final vault = cipher.mintKey();
      final entryKey = cipher.mintKey();
      final wrapped = await cipher.wrapWith(vault, entryKey);
      expect(await cipher.unwrapWith(vault, wrapped), entryKey);
      expect(await cipher.unwrapWith(cipher.mintKey(), wrapped), isNull);
    });

    test("carries the count the account minted it at", () async {
      final secrets = await cipher.accountSecretsOf(
        RecoveryPhrase.mint(Random(37)),
      );
      final material = await cipher.mintMaterial(
        secrets,
        count: KeyMaterial.firstCount,
      );
      final minted = await cipher.mintMaterial(
        secrets,
        count: material.count + 1,
      );
      expect(minted.count, KeyMaterial.firstCount + 1);
      expect(minted.isAfter(material), isTrue);
      expect(material.isAfter(minted), isFalse);
      expect(material.isAfter(material), isFalse);
      expect(KeyMaterial.decode(minted.encoded), minted);
    });

    test("is nothing at all where the bytes carry no proof", () async {
      final secrets = await cipher.accountSecretsOf(
        RecoveryPhrase.mint(Random(39)),
      );
      final material = await cipher.mintMaterial(
        secrets,
        count: KeyMaterial.firstCount,
      );
      expect(KeyMaterial.decode(Bytes.of(const [1, 2, 3])), isNull);
      expect(
        KeyMaterial.decode(
          Bytes.of(
            material.encoded.value.sublist(
              0,
              KeyMaterial.length - KeyLength.signature,
            ),
          ),
        ),
        isNull,
      );
    });

    test("is vouched for by the identity the phrase derives and no "
        "other", () async {
      final secrets = await cipher.accountSecretsOf(
        RecoveryPhrase.mint(Random(41)),
      );
      final other = await cipher.accountSecretsOf(
        RecoveryPhrase.mint(Random(43)),
      );
      final material = await cipher.mintMaterial(
        secrets,
        count: KeyMaterial.firstCount,
      );
      expect(await cipher.vouchesFor(secrets.identity, material), isTrue);
      expect(await cipher.vouchesFor(other.identity, material), isFalse);
      expect(
        await cipher.vouchesFor(
          secrets.identity,
          material.copyWith(seed: cipher.mintKey()),
        ),
        isFalse,
      );
      expect(
        await cipher.vouchesFor(
          secrets.identity,
          material.copyWith(count: material.count + 9),
        ),
        isFalse,
      );
      final forged = await cipher.mintMaterial(
        other,
        count: KeyMaterial.firstCount + 9,
      );
      expect(
        await cipher.vouchesFor(
          secrets.identity,
          forged.copyWith(recovery: secrets.identity),
        ),
        isFalse,
      );
    });

    test("is never what a log would print", () {
      final printed = Bytes.of(const [101, 102, 103]).toString();
      expect(printed, isNot(contains(RegExp("10[123]"))));
    });
  });
}
