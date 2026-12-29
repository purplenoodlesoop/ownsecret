import "package:flutter_test/flutter_test.dart";
import "package:ownsecret/cipher/model/bytes.dart";
import "package:ownsecret/cipher/model/cipher.dart";
import "package:ownsecret/cipher/model/identified.dart";
import "package:ownsecret/cipher/model/keys.dart";
import "package:ownsecret/cipher/model/purpose.dart";
import "package:ownsecret/gen/ownsecret/v1/common.pb.dart"
    show JoinRequest, NewDevice;
import "package:ownsecret/lattice/model/lattice_library.dart";
import "package:ownsecret/phrase/model/recovery_phrase.dart";

import "fake/vectors.dart";

void main() {
  const cipher = Cipher(LatticeLibrary());

  Purpose purposeOf(String label, String context) => switch (label) {
    "entry-key" => Purpose.entryKey(context),
    "entry-name" => Purpose.entryName(context),
    "link-secret" => Purpose.linkSecret(context),
    "export-key" => Purpose.exportKey(context),
    "key-material" => const Purpose.keyMaterial(),
    _ => const Purpose.keptSession(),
  };

  RecoveryPhrase phraseOf(String words) =>
      (PhraseResult.parse(words) as PhraseAccepted).phrase;

  test("seeds and phrases give the keys that the file says", () async {
    for (final line in "keys.txt".vectors) {
      switch (line) {
        case ["seed", final seed, final sealing]:
          expect(await cipher.sealingKeyOf(seed.unhex), sealing.unhex);
        case [
          "phrase",
          final words,
          final classical,
          final lattice,
          final sealingSeed,
          final identity,
          final sealing,
          final fingerprint,
        ]:
          final secrets = await cipher.accountSecretsOf(
            phraseOf(words.replaceAll(".", " ")),
          );
          expect(secrets.signing.classical, classical.unhex);
          expect(secrets.signing.lattice, lattice.unhex);
          expect(secrets.sealingSeed, sealingSeed.unhex);
          expect(secrets.identity.signingKey, identity.unhex);
          expect(secrets.identity.sealingKey, sealing.unhex);
          expect(
            await cipher.identified(identity.unhex),
            Identified(
              classical: secrets.former.identity.signingKey,
              fingerprint: fingerprint.unhex,
            ),
          );
        default:
          fail("not a case: ${line.first}");
      }
    }
  });

  test("what others sealed opens, for its purpose alone", () async {
    for (final [seed, label, context, secret, sealed] in "sealed.txt".vectors) {
      final purpose = purposeOf(
        label,
        String.fromCharCodes(context.unhex.value),
      );
      expect(
        await cipher.openSealed(seed.unhex, sealed.unhex, purpose),
        secret.unhex,
        reason: label,
      );
      expect(
        await cipher.openSealed(
          seed.unhex,
          sealed.unhex,
          const Purpose.entryKey("another"),
        ),
        isNull,
      );
    }
  });

  test("what an account kept for itself elsewhere opens here", () async {
    for (final [seed, label, context, secret, kept] in "own.txt".vectors) {
      final material = KeyMaterial(
        seed: seed.unhex,
        recovery: AccountIdentity(
          signingKey: Bytes.of(const []),
          sealingKey: Bytes.of(const []),
        ),
        count: 1,
        proof: Bytes.of(const []),
      );
      final purpose = purposeOf(
        label,
        String.fromCharCodes(context.unhex.value),
      );
      expect(await cipher.openOwn(material, kept.unhex, purpose), secret.unhex);
      expect(
        await cipher.openOwn(
          material,
          kept.unhex,
          const Purpose.linkSecret("another"),
        ),
        isNull,
      );
    }
  });

  test("key material is laid out and vouched for as the file says", () async {
    final secrets = await cipher.accountSecretsOf(
      phraseOf(
        "legal winner thank year wave sausage worth useful legal winner thank "
        "yellow",
      ),
    );
    for (final [seed, count, former, encoded] in "key-material.txt".vectors) {
      final material = KeyMaterial.decode(encoded.unhex)!;
      expect(material.seed, seed.unhex);
      expect(material.count, int.parse(count));
      expect(material.formerSeed ?? KeyMaterial.noSeed, former.unhex);
      expect(material.encoded, encoded.unhex);
      expect(await cipher.vouchesFor(secrets.identity, material), isTrue);
    }
  });

  for (final (folder, formerly) in [("", false), ("former/", true)]) {
    test("$folder proofs of an account's key hold for it alone", () async {
      for (final line in "${folder}account-key-proof.txt".vectors) {
        final [identity, accountKey, signed, signature] = line.sublist(
          line.length - 4,
        );
        expect(
          cipher.accountKeyProofMessage(
            identityKey: identity.unhex,
            accountKey: accountKey.unhex,
          ),
          signed.unhex,
        );
        Future<bool> proves(Bytes key, Bytes account, Bytes proof) =>
            cipher.provesAccountKey(
              identityKey: key,
              accountKey: account,
              proof: proof,
            );
        final whole = accountKey != "-";
        expect(
          await proves(identity.unhex, accountKey.unhex, signature.unhex),
          whole,
        );
        expect(
          await proves(identity.unhex, cipher.mintKey(), signature.unhex),
          isFalse,
        );
        expect(
          await proves(cipher.mintKey(), accountKey.unhex, signature.unhex),
          isFalse,
        );
        expect(
          await proves(identity.unhex, accountKey.unhex, Bytes.of(const [])),
          isFalse,
        );
      }
    });

    test("$folder digits of a share are the file's", () async {
      Identified one(String field) => formerly
          ? Identified(classical: field.unhex)
          : Identified(classical: field.unhex, fingerprint: field.unhex);
      for (final [owner, opening, invited, answer, commitment, digits]
          in "${folder}share-code.txt".vectors) {
        expect(
          await cipher.shareDigitsOf(
            owner: one(owner),
            opening: opening.unhex,
            invited: one(invited),
            answer: answer.unhex,
          ),
          digits,
        );
        expect(
          await cipher.shareCommitmentOf(opening.unhex, formerly: formerly),
          commitment.unhex,
        );
      }
    });

    test("$folder entries are bound to the bytes the file says", () {
      for (final [account, entry, version, bound]
          in "${folder}entry-seal.txt".vectors) {
        expect(
          cipher.entrySealBinding(
            accountId: account.plain,
            entryId: entry.plain,
            version: int.parse(version),
            formerly: formerly,
          ),
          bound.unhex,
        );
      }
    });
  }

  test("a device is vouched for as the file says", () async {
    for (final [seed, signing, sealing, vouch] in "vouch.txt".vectors) {
      expect(
        await cipher.vouchOf(
          seed.unhex,
          signingKey: signing.unhex,
          sealingKey: sealing.unhex,
        ),
        vouch.unhex,
      );
    }
  });

  test("what crossed a join elsewhere opens here", () async {
    for (final [
          seed,
          device,
          name,
          signing,
          opening,
          offer,
          answer,
          secret,
          sealed,
        ]
        in "join-sealed.txt".vectors) {
      final request = JoinRequest(
        device: NewDevice(
          name: name,
          publicKey: (await cipher.sealingKeyOf(device.unhex)).value,
          signingKey: signing.unhex.value,
        ),
        joinCommitment: (await cipher.joinCommitmentOf(opening.unhex)).value,
        joinOpening: opening.unhex.value,
        joinAnswer: answer.unhex.value,
      );
      expect(await cipher.accountOfferOf(seed.unhex, request), offer.unhex);
      final reached = await cipher.accountSideOf(seed.unhex, request);
      expect(
        await cipher.openAcrossJoin(
          sealingSeed: device.unhex,
          reached: reached!,
          sealed: sealed.unhex,
        ),
        secret.unhex,
      );
    }
  });
}
