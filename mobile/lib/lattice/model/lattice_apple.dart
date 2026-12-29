import "package:flutter/foundation.dart";
import "package:flutter/services.dart";
import "package:ownsecret/cipher/model/bytes.dart";
import "package:ownsecret/lattice/model/lattice.dart";

final class LatticeApple implements Lattice {
  LatticeApple._(this._otherwise);

  static const channel = MethodChannel("ownsecret/lattice");

  final Lattice _otherwise;

  late final Future<bool> _isThere = _asked();

  static Lattice orElse(Lattice otherwise) => switch (defaultTargetPlatform) {
    TargetPlatform.iOS || TargetPlatform.macOS => LatticeApple._(otherwise),
    TargetPlatform.android ||
    TargetPlatform.linux ||
    TargetPlatform.windows ||
    TargetPlatform.fuchsia => otherwise,
  };

  static Future<bool> _asked() async {
    try {
      return await channel.invokeMethod<bool>("isThere") ?? false;
    } on MissingPluginException catch (_) {
      return false;
    }
  }

  @override
  Future<Bytes> kemKeyOf(Bytes seed) async => await _isThere
      ? _sure("make a key", await _made("kemKey", [seed]))
      : _otherwise.kemKeyOf(seed);

  @override
  Future<Encapsulated?> encapsulated(Bytes kemKey) async {
    if (!await _isThere) {
      return _otherwise.encapsulated(kemKey);
    }
    final made = await _made("encapsulate", [kemKey]);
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
    if (!await _isThere) {
      return _otherwise.decapsulated(seed, ciphertext);
    }
    final secret = await _made("decapsulate", [seed, ciphertext]);
    return secret == null ? null : Bytes(secret);
  }

  @override
  Future<Bytes> signingKeyOf(Bytes seed) async => await _isThere
      ? _sure("make a signing key", await _made("signingKey", [seed]))
      : _otherwise.signingKeyOf(seed);

  @override
  Future<Bytes> signed(Bytes seed, Bytes message) async => await _isThere
      ? _sure("sign", await _made("sign", [seed, message]))
      : _otherwise.signed(seed, message);

  @override
  Future<bool> verifies(
    Bytes signingKey,
    Bytes message,
    Bytes signature,
  ) async => await _isThere
      ? await _made("verify", [signingKey, message, signature]) != null
      : _otherwise.verifies(signingKey, message, signature);

  Future<Uint8List?> _made(String method, List<Bytes> given) => channel
      .invokeMethod<Uint8List>(method, given.map((one) => one.value).toList());

  Bytes _sure(String step, Uint8List? made) =>
      made == null ? (throw LatticeFailure(step)) : Bytes(made);
}
