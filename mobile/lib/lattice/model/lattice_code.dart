import "dart:typed_data";

import "package:cryptography_plus/cryptography_plus.dart" show SecretKeyData;
import "package:ownsecret/cipher/model/bytes.dart";
import "package:ownsecret/lattice/model/lattice.dart";

abstract base class LatticeCode implements Lattice {
  const LatticeCode();

  static const _coins = 32;

  Future<Uint8List?> run(LatticeCall call, List<Uint8List> given);

  @override
  Future<Bytes> kemKeyOf(Bytes seed) =>
      _sure("make a key", LatticeCall.kemKey, [seed.value]);

  @override
  Future<Encapsulated?> encapsulated(Bytes kemKey) =>
      encapsulatedWith(_minted(), kemKey);

  Future<Encapsulated?> encapsulatedWith(Bytes coins, Bytes kemKey) async {
    if (kemKey.length != Lattice.kemKeyLength) {
      return null;
    }
    final made = await run(LatticeCall.encapsulate, [
      kemKey.value,
      coins.value,
    ]);
    return made == null
        ? null
        : (
            ciphertext: Bytes(
              Uint8List.sublistView(made, 0, Lattice.ciphertextLength),
            ),
            secret: Bytes(
              Uint8List.sublistView(made, Lattice.ciphertextLength),
            ),
          );
  }

  @override
  Future<Bytes?> decapsulated(Bytes seed, Bytes ciphertext) async {
    if (ciphertext.length != Lattice.ciphertextLength) {
      return null;
    }
    final secret = await run(LatticeCall.decapsulate, [
      seed.value,
      ciphertext.value,
    ]);
    return secret == null ? null : Bytes(secret);
  }

  @override
  Future<Bytes> signingKeyOf(Bytes seed) =>
      _sure("make a signing key", LatticeCall.signingKey, [seed.value]);

  @override
  Future<Bytes> signed(Bytes seed, Bytes message) =>
      signedWith(_minted(), seed, message, Bytes.of(const []));

  Future<Bytes> signedWith(
    Bytes coins,
    Bytes seed,
    Bytes message,
    Bytes context,
  ) => _sure("sign", LatticeCall.sign, [
    message.value,
    context.value,
    coins.value,
    seed.value,
  ]);

  @override
  Future<bool> verifies(Bytes signingKey, Bytes message, Bytes signature) =>
      verifiesIn(Bytes.of(const []), signingKey, message, signature);

  Future<bool> verifiesIn(
    Bytes context,
    Bytes signingKey,
    Bytes message,
    Bytes signature,
  ) async =>
      signingKey.length == Lattice.signingKeyLength &&
      signature.length == Lattice.signatureLength &&
      await run(LatticeCall.verify, [
            signature.value,
            message.value,
            context.value,
            signingKey.value,
          ]) !=
          null;

  Bytes _minted() => Bytes.of(SecretKeyData.random(length: _coins).bytes);

  Future<Bytes> _sure(
    String step,
    LatticeCall call,
    List<Uint8List> given,
  ) async {
    final made = await run(call, given);
    return made == null ? (throw LatticeFailure(step)) : Bytes(made);
  }
}

enum LatticeCall {
  kemKey(Lattice.kemKeyLength),
  encapsulate(Lattice.ciphertextLength + Lattice.secretLength),
  decapsulate(Lattice.secretLength),
  signingKey(Lattice.signingKeyLength),
  sign(Lattice.signatureLength),
  verify(0);

  const LatticeCall(this.answers);

  final int answers;
}
