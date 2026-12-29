import "dart:convert";

import "package:cryptography_plus/cryptography_plus.dart" as crypto;
import "package:cryptography_plus/dart.dart" as crypto;
import "package:ownsecret/cipher/model/bytes.dart";
import "package:ownsecret/cipher/model/cipher.dart";

extension FormerSealing on Bytes {
  Future<Bytes> sealedAsBefore(Bytes secret) async {
    const exchange = crypto.DartX25519();
    final ephemeral = await exchange.newKeyPair();
    final ephemeralPublic = (await ephemeral.extractPublicKey()).bytes;
    final shared = await exchange.sharedSecretKey(
      keyPair: ephemeral,
      remotePublicKey: crypto.SimplePublicKey(
        value,
        type: crypto.KeyPairType.x25519,
      ),
    );
    final key =
        await crypto.Hkdf(
          hmac: crypto.Hmac.sha512(),
          outputLength: Cipher.keyLength,
        ).deriveKey(
          secretKey: shared,
          nonce: ephemeralPublic,
          info: utf8.encode("ownsecret/v1/seal"),
        );
    final box = await crypto.Xchacha20.poly1305Aead().encrypt(
      secret.value,
      secretKey: key,
    );
    return Bytes.of(ephemeralPublic + box.concatenation());
  }
}
