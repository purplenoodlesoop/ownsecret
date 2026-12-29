import "dart:js_interop";
import "dart:js_interop_unsafe";
import "dart:math";
import "dart:typed_data";

import "package:ownsecret/cipher/model/bytes.dart";
import "package:ownsecret/session/model/passkeys.dart";
import "package:web/web.dart" as web;

final class BrowserPasskeys implements Passkeys {
  const BrowserPasskeys();

  static const _named = "OwnSecret";

  static const _publicKey = "public-key";

  static const _required = "required";

  static const _es256 = -7;

  static const _rs256 = -257;

  @override
  Future<Enrolment> enrol({required Bytes salt, required String named}) async {
    if (!_offered) {
      return const Enrolment.refused(PasskeyRefusal.none);
    }
    final made = await _made(salt, named);
    if (made == null) {
      return const Enrolment.refused(PasskeyRefusal.declined);
    }
    final credential = Bytes(made.rawId.toDart.asUint8List());
    final prf = (made.getClientExtensionResults() as _Outputs).prf;
    final given = prf?.results?.first;
    if (given != null) {
      return Enrolment.made(
        credential: credential,
        secret: Bytes(given.toDart.asUint8List()),
      );
    }
    if (prf?.enabled != true) {
      return const Enrolment.refused(PasskeyRefusal.noSecret);
    }
    final secret = await this.secret(credential: credential, salt: salt);
    return secret == null
        ? const Enrolment.refused(PasskeyRefusal.noSecret)
        : Enrolment.made(credential: credential, secret: secret);
  }

  @override
  Future<Bytes?> secret({
    required Bytes credential,
    required Bytes salt,
  }) async {
    if (!_offered) {
      return null;
    }
    try {
      final given = await web.window.navigator.credentials
          .get(
            web.CredentialRequestOptions(
              publicKey: web.PublicKeyCredentialRequestOptions(
                challenge: _random(32),
                allowCredentials: [
                  web.PublicKeyCredentialDescriptor(
                    type: _publicKey,
                    id: credential.value.toJS,
                  ),
                ].toJS,
                userVerification: _required,
                extensions: _evaluating(salt),
              ),
            ),
          )
          .toDart;
      final first = given == null
          ? null
          : ((given as web.PublicKeyCredential).getClientExtensionResults()
                    as _Outputs)
                .prf
                ?.results
                ?.first;
      return first == null ? null : Bytes(first.toDart.asUint8List());
    } on Object catch (_) {
      return null;
    }
  }

  static bool get _offered =>
      web.window.isSecureContext &&
      globalContext.has("PublicKeyCredential") &&
      web.window.navigator.has("credentials");

  static Future<web.PublicKeyCredential?> _made(
    Bytes salt,
    String named,
  ) async {
    try {
      final made = await web.window.navigator.credentials
          .create(
            web.CredentialCreationOptions(
              publicKey: web.PublicKeyCredentialCreationOptions(
                rp: web.PublicKeyCredentialRpEntity(name: _named),
                user: web.PublicKeyCredentialUserEntity(
                  name: named,
                  id: _random(16),
                  displayName: named,
                ),
                challenge: _random(32),
                pubKeyCredParams: [
                  web.PublicKeyCredentialParameters(
                    type: _publicKey,
                    alg: _es256,
                  ),
                  web.PublicKeyCredentialParameters(
                    type: _publicKey,
                    alg: _rs256,
                  ),
                ].toJS,
                authenticatorSelection: web.AuthenticatorSelectionCriteria(
                  residentKey: _required,
                  userVerification: _required,
                ),
                extensions: _evaluating(salt),
              ),
            ),
          )
          .toDart;
      return made as web.PublicKeyCredential?;
    } on Object catch (_) {
      return null;
    }
  }

  static web.AuthenticationExtensionsClientInputs _evaluating(Bytes salt) =>
      web.AuthenticationExtensionsClientInputs(
        prf: web.AuthenticationExtensionsPRFInputs(
          eval: web.AuthenticationExtensionsPRFValues(first: salt.value.toJS),
        ),
      );

  static JSUint8Array _random(int length) {
    final random = Random.secure();
    return Uint8List.fromList(List.generate(length, (_) => random.nextInt(256)))
        .toJS;
  }
}

final class BrowserShelf implements Shelf {
  const BrowserShelf();

  static const _key = "ownsecret.kept";

  @override
  Future<String?> read() async => web.window.localStorage.getItem(_key);

  @override
  Future<void> write(String kept) async =>
      web.window.localStorage.setItem(_key, kept);

  @override
  Future<void> clear() async => web.window.localStorage.removeItem(_key);

  @override
  Future<void> persist() async {
    try {
      await web.window.navigator.storage.persist().toDart;
    } on Object catch (_) {
      return;
    }
  }
}

extension type _Outputs._(JSObject _) implements JSObject {
  external _PrfOutputs? get prf;
}

extension type _PrfOutputs._(JSObject _) implements JSObject {
  external bool? get enabled;

  external _PrfValues? get results;
}

extension type _PrfValues._(JSObject _) implements JSObject {
  external JSArrayBuffer? get first;
}
