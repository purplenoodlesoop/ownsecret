import "package:ownsecret/cipher/model/bytes.dart";

typedef Encapsulated = ({Bytes ciphertext, Bytes secret});

abstract interface class Lattice {
  static const kemSeedLength = 64;
  static const kemKeyLength = 1184;
  static const ciphertextLength = 1088;
  static const secretLength = 32;
  static const signingSeedLength = 32;
  static const signingKeyLength = 1952;
  static const signatureLength = 3309;

  Future<Bytes> kemKeyOf(Bytes seed);

  Future<Encapsulated?> encapsulated(Bytes kemKey);

  Future<Bytes?> decapsulated(Bytes seed, Bytes ciphertext);

  Future<Bytes> signingKeyOf(Bytes seed);

  Future<Bytes> signed(Bytes seed, Bytes message);

  Future<bool> verifies(Bytes signingKey, Bytes message, Bytes signature);
}

final class LatticeFailure implements Exception {
  const LatticeFailure(this.step);

  final String step;

  @override
  String toString() => "The lattice code could not $step.";
}
