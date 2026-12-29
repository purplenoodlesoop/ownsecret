part of "cipher.dart";

extension CipherSigning on Cipher {
  Bytes mintNonce() =>
      Bytes.of(SecretKeyData.random(length: Cipher.nonceLength).bytes);

  Bytes callProofMessage({
    required Bytes serverName,
    required String method,
    required int madeAtMillis,
    required Bytes nonce,
    required Bytes body,
  }) => Bytes(
    Tagged.formerly("call-proof", [
      serverName.value,
      Tagged.text(method),
      Tagged.eight(madeAtMillis),
      nonce.value,
      body.value,
    ]),
  );

  Bytes recoveryMessage({
    required String challenge,
    required Bytes sealingKey,
    required Bytes signingKey,
  }) => Bytes(
    Tagged("recovery", [
      Tagged.text(challenge),
      sealingKey.value,
      signingKey.value,
    ]),
  );

  Bytes keyMaterialMessage(KeyMaterial material) => Bytes(
    material.isFormer
        ? Tagged.formerly("key-material", [
            material.seed.value,
            material.recovery.signingKey.value,
            material.recovery.sealingKey.value,
            Tagged.eight(material.count),
          ])
        : Tagged("key-material", [
            material.seed.value,
            Tagged.eight(material.count),
            material.recovery.signingKey.value,
            material.recovery.sealingKey.value,
            (material.formerSeed ?? KeyMaterial.noSeed).value,
          ]),
  );

  Future<KeyMaterial> mintMaterial(
    AccountSecrets secrets, {
    required int count,
    Bytes? formerSeed,
  }) async {
    final unsigned = KeyMaterial(
      seed: mintKey(),
      recovery: secrets.identity,
      count: count,
      proof: Bytes.of(const []),
      formerSeed: formerSeed,
    );
    return unsigned.copyWith(
      proof: await signAsAccount(secrets, keyMaterialMessage(unsigned)),
    );
  }

  Future<bool> vouchesFor(AccountIdentity recovery, KeyMaterial material) =>
      material.recovery != recovery
      ? Future.value(false)
      : verifiesAs(
          recovery.signingKey,
          keyMaterialMessage(material),
          material.proof,
        );

  Future<Bytes> signAsAccount(AccountSecrets secrets, Bytes message) async =>
      Bytes.of([
        ...(await signWith(secrets.signing.classical, message)).value,
        ...(await _lattice.signed(secrets.signing.lattice, message)).value,
      ]);

  Future<bool> verifiesAs(
    Bytes identityKey,
    Bytes message,
    Bytes signature,
  ) async {
    if (identityKey.isFormerKey) {
      return signature.length == KeyLength.formerSignature &&
          await verifyWith(identityKey, message, signature);
    }
    return identityKey.length == KeyLength.signing &&
        signature.length == KeyLength.signature &&
        await verifyWith(
          identityKey.classical,
          message,
          signature.from(0, KeyLength.formerSignature),
        ) &&
        await _lattice.verifies(
          identityKey.lattice,
          message,
          signature.from(KeyLength.formerSignature),
        );
  }

  Future<Bytes> signWith(Bytes signingSeed, Bytes message) async {
    final pair = await Cipher._signing.newKeyPairFromSeed(signingSeed.value);
    final signature = await Cipher._signing.sign(message.value, keyPair: pair);
    return Bytes.of(signature.bytes);
  }

  Future<bool> verifyWith(
    Bytes signingKey,
    Bytes message,
    Bytes signature,
  ) async {
    try {
      return await Cipher._signing.verify(
        message.value,
        signature: Signature(
          signature.value,
          publicKey: SimplePublicKey(
            signingKey.value,
            type: KeyPairType.ed25519,
          ),
        ),
      );
    } on Object catch (_) {
      return false;
    }
  }
}
