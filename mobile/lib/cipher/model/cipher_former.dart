part of "cipher.dart";

extension CipherFormer on Cipher {
  Future<Bytes> formerKeyOf(Bytes sealingSeed) async => _publicBytes(
    await Cipher._exchange.newKeyPairFromSeed(sealingSeed.value),
  );

  Future<Bytes> sealFormerly(Bytes formerKey, Bytes secret) async {
    if (!formerKey.isFormerKey) {
      throw const UnsealableKey();
    }
    final ephemeral = await Cipher._exchange.newKeyPair();
    final ephemeralPublic = await _publicBytes(ephemeral);
    final key = await _formerSealKey(
      keyPair: ephemeral,
      remote: formerKey,
      ephemeral: ephemeralPublic,
      sealedTo: formerKey,
    );
    if (key == null) {
      throw const UnsealableKey();
    }
    final box = await wrapWith(key, secret);
    return Bytes.of([...ephemeralPublic.value, ...box.value]);
  }

  Future<Bytes?> openFormerly(Bytes sealingSeed, Bytes sealed) async {
    if (sealed.length <= KeyLength.former) {
      return null;
    }
    final ephemeral = sealed.classical;
    final box = sealed.from(KeyLength.former);
    final pair = await Cipher._exchange.newKeyPairFromSeed(sealingSeed.value);
    for (final sealedTo in [await _publicBytes(pair), null]) {
      final key = await _formerSealKey(
        keyPair: pair,
        remote: ephemeral,
        ephemeral: ephemeral,
        sealedTo: sealedTo,
      );
      final opened = key == null ? null : await _open(box, key);
      if (opened != null) {
        return opened;
      }
    }
    return null;
  }

  Future<Bytes> _formerSeed(Bytes words, String info) => _formerlyDerived(
    words,
    nonce: Tagged.text("${Tagged.formerDomain}phrase"),
    info: Tagged.text("${Tagged.formerDomain}$info"),
  );

  Future<Bytes?> _formerSealKey({
    required KeyPair keyPair,
    required Bytes remote,
    required Bytes ephemeral,
    required Bytes? sealedTo,
  }) async {
    final shared = await _agreed(keyPair: keyPair, remote: remote);
    return shared == null
        ? null
        : _formerlyDerived(
            shared,
            nonce: ephemeral.value,
            info: sealedTo == null
                ? Tagged.text("${Tagged.formerDomain}seal")
                : Tagged.formerly("seal-to", [sealedTo.value]),
          );
  }

  Future<Bytes> _formerlyDerived(
    Bytes secret, {
    required Uint8List nonce,
    required Uint8List info,
  }) async => Bytes.of(
    (await Hkdf(hmac: Hmac.sha512(), outputLength: Cipher.keyLength).deriveKey(
      secretKey: SecretKey(secret.value),
      nonce: nonce,
      info: info,
    )).bytes,
  );
}
