part of "cipher.dart";

extension CipherSharing on Cipher {
  Future<Identified> identified(Bytes identityKey) async =>
      identityKey.length == KeyLength.signing
      ? Identified(
          classical: identityKey.classical,
          fingerprint: await _hashed(Tagged("identity", [identityKey.value])),
        )
      : Identified(classical: identityKey);

  Bytes mintAnswer() =>
      Bytes.of(SecretKeyData.random(length: Cipher.openingLength).bytes);

  Future<Bytes> shareCommitmentOf(Bytes opening, {required bool formerly}) =>
      _hashed(_shared("share-commitment", [opening.value], formerly: formerly));

  Future<bool> opens(Bytes opening, Bytes commitment) async =>
      opening.length == Cipher.openingLength &&
      (await shareCommitmentOf(opening, formerly: false) == commitment ||
          await shareCommitmentOf(opening, formerly: true) == commitment);

  Future<String> shareDigitsOf({
    required Identified owner,
    required Bytes opening,
    required Identified invited,
    required Bytes answer,
  }) async {
    final formerly = owner.isFormer || invited.isFormer;
    final offering = _shared("share-offering", [
      _shown(owner, formerly: formerly).value,
      (await shareCommitmentOf(opening, formerly: formerly)).value,
    ], formerly: formerly);
    return digitsOf(
      Bytes(
        _shared("share-transcript", [
          offering,
          _shown(invited, formerly: formerly).value,
          answer.value,
          opening.value,
        ], formerly: formerly),
      ),
    );
  }

  Bytes _shown(Identified one, {required bool formerly}) =>
      formerly ? one.classical : one.inDigits;

  Tagged _shared(
    String purpose,
    List<Uint8List> parts, {
    required bool formerly,
  }) => formerly ? Tagged.formerly(purpose, parts) : Tagged(purpose, parts);

  Future<Bytes> _hashed(Uint8List bytes) async =>
      Bytes.of((await Cipher._digest.hash(bytes)).bytes);
}
