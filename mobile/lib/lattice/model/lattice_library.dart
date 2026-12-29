@DefaultAsset("package:ownsecret/lattice/model/lattice_library.dart")
library;

import "dart:ffi";
import "dart:typed_data";

import "package:ownsecret/lattice/model/lattice.dart";
import "package:ownsecret/lattice/model/lattice_apple.dart";
import "package:ownsecret/lattice/model/lattice_code.dart";

extension type PlatformLattice._(Lattice made) {
  PlatformLattice() : this._(LatticeApple.orElse(const LatticeLibrary()));
}

final class LatticeLibrary extends LatticeCode {
  const LatticeLibrary();

  @override
  Future<Uint8List?> run(LatticeCall call, List<Uint8List> given) async {
    final made = Uint8List(call.answers);
    final failed = switch ((call, given)) {
      (LatticeCall.kemKey, [final seed]) => _kemPublic(
        made.address,
        seed.address,
      ),
      (LatticeCall.encapsulate, [final key, final coins]) => _encapsulate(
        made.address,
        Uint8List.sublistView(made, Lattice.ciphertextLength).address,
        key.address,
        coins.address,
      ),
      (LatticeCall.decapsulate, [final seed, final ciphertext]) => _decapsulate(
        made.address,
        seed.address,
        ciphertext.address,
      ),
      (LatticeCall.signingKey, [final seed]) => _signPublic(
        made.address,
        seed.address,
      ),
      (
        LatticeCall.sign,
        [final message, final context, final coins, final seed],
      ) =>
        _sign(
          made.address,
          message.address,
          message.length,
          context.address,
          context.length,
          coins.address,
          seed.address,
        ),
      (
        LatticeCall.verify,
        [final signature, final message, final context, final key],
      ) =>
        _verify(
          signature.address,
          message.address,
          message.length,
          context.address,
          context.length,
          key.address,
        ),
      _ => throw ArgumentError.value(given.length, call.name),
    };
    return failed == 0 ? made : null;
  }

  @Native<Int Function(Pointer<Uint8>, Pointer<Uint8>)>(
    symbol: "lattice_kem_public",
    isLeaf: true,
  )
  external static int _kemPublic(Pointer<Uint8> key, Pointer<Uint8> seed);

  @Native<
    Int Function(Pointer<Uint8>, Pointer<Uint8>, Pointer<Uint8>, Pointer<Uint8>)
  >(symbol: "lattice_kem_encapsulate", isLeaf: true)
  external static int _encapsulate(
    Pointer<Uint8> ciphertext,
    Pointer<Uint8> secret,
    Pointer<Uint8> key,
    Pointer<Uint8> coins,
  );

  @Native<Int Function(Pointer<Uint8>, Pointer<Uint8>, Pointer<Uint8>)>(
    symbol: "lattice_kem_decapsulate",
    isLeaf: true,
  )
  external static int _decapsulate(
    Pointer<Uint8> secret,
    Pointer<Uint8> seed,
    Pointer<Uint8> ciphertext,
  );

  @Native<Int Function(Pointer<Uint8>, Pointer<Uint8>)>(
    symbol: "lattice_sign_public",
    isLeaf: true,
  )
  external static int _signPublic(Pointer<Uint8> key, Pointer<Uint8> seed);

  @Native<
    Int Function(
      Pointer<Uint8>,
      Pointer<Uint8>,
      Size,
      Pointer<Uint8>,
      Size,
      Pointer<Uint8>,
      Pointer<Uint8>,
    )
  >(symbol: "lattice_sign", isLeaf: true)
  external static int _sign(
    Pointer<Uint8> signature,
    Pointer<Uint8> message,
    int messageLength,
    Pointer<Uint8> context,
    int contextLength,
    Pointer<Uint8> coins,
    Pointer<Uint8> seed,
  );

  @Native<
    Int Function(
      Pointer<Uint8>,
      Pointer<Uint8>,
      Size,
      Pointer<Uint8>,
      Size,
      Pointer<Uint8>,
    )
  >(symbol: "lattice_verify", isLeaf: true)
  external static int _verify(
    Pointer<Uint8> signature,
    Pointer<Uint8> message,
    int messageLength,
    Pointer<Uint8> context,
    int contextLength,
    Pointer<Uint8> key,
  );
}
