import "dart:convert";

import "package:ownsecret/cipher/model/bytes.dart";
import "package:ownsecret/cipher/model/cipher.dart";
import "package:ownsecret/cipher/model/keys.dart";
import "package:ownsecret/session/model/account.dart";
import "package:ownsecret/session/model/session.dart";

final class KeptSessions {
  const KeptSessions(this.cipher);

  final Cipher cipher;

  static const _accountField = "account";
  static const _formerSealingSeedField = "sealingSeed";
  static const _sealingSeedField = "presentSealingSeed";
  static const _signingSeedField = "signingSeed";
  static const _materialField = "material";

  Map<String, Object?> held(SessionSignedIn session) => {
    _accountField: session.account.toJson(),
    if (session.device.sealingSeed case final seed?)
      _sealingSeedField: base64Encode(seed.value),
    if (session.device.formerSealingSeed case final seed?)
      _formerSealingSeedField: base64Encode(seed.value),
    _signingSeedField: base64Encode(session.device.signingSeed.value),
    _materialField: base64Encode(session.material.encoded.value),
  };

  Future<Session> of(Object? decoded) {
    if (decoded is! Map<String, Object?>) {
      throw const FormatException("What is kept is no session.");
    }
    return signedIn(
      account: decoded[_accountField],
      sealingSeed: decoded[_sealingSeedField],
      formerSealingSeed: decoded[_formerSealingSeedField],
      signingSeed: decoded[_signingSeedField],
      material: decoded[_materialField],
    );
  }

  Future<Session> signedIn({
    required Object? account,
    required Object? formerSealingSeed,
    required Object? signingSeed,
    required Object? material,
    Object? sealingSeed,
  }) async {
    if (account is! Map<String, Object?> ||
        sealingSeed is! String? ||
        formerSealingSeed is! String? ||
        sealingSeed == null && formerSealingSeed == null ||
        signingSeed is! String ||
        material is! String) {
      throw const FormatException("What is kept is no session.");
    }
    final held = KeyMaterial.decode(Bytes.of(base64Decode(material)));
    if (held == null) {
      throw const FormatException("What is kept is no key material.");
    }
    return Session.signedIn(
      account: Account.fromJson(account),
      device: await cipher.deviceSecretsOf(
        sealingSeed: _seed(sealingSeed),
        formerSealingSeed: _seed(formerSealingSeed),
        signingSeed: Bytes.of(base64Decode(signingSeed)),
      ),
      material: held,
    );
  }

  static Bytes? _seed(String? kept) =>
      kept == null ? null : Bytes.of(base64Decode(kept));
}
