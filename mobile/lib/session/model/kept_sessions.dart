import "dart:convert";

import "package:ownsecret/address/model/email_address.dart";
import "package:ownsecret/address/model/pair.dart";
import "package:ownsecret/address/model/server_address.dart";
import "package:ownsecret/cipher/model/bytes.dart";
import "package:ownsecret/cipher/model/cipher.dart";
import "package:ownsecret/cipher/model/keys.dart";
import "package:ownsecret/gen/ownsecret/v1/account.pb.dart";
import "package:ownsecret/session/model/account.dart";
import "package:ownsecret/session/model/session.dart";
import "package:ownsecret/signup/model/new_account.dart";
import "package:protobuf/protobuf.dart";

final class KeptSessions {
  const KeptSessions(this.cipher);

  final Cipher cipher;

  static const _accountField = "account";
  static const _formerSealingSeedField = "sealingSeed";
  static const _sealingSeedField = "presentSealingSeed";
  static const _signingSeedField = "signingSeed";
  static const _materialField = "material";
  static const _serverField = "server";
  static const _emailField = "email";
  static const _requestField = "request";

  Map<String, Object?> held(SessionSignedIn session) => {
    _accountField: session.account.toJson(),
    ..._keys(session.device, session.material),
  };

  Map<String, Object?> begun(NewAccount account) => {
    _serverField: account.pair.server.text,
    _emailField: account.pair.email.text,
    _requestField: base64Encode(account.request.writeToBuffer()),
    ..._keys(account.device, account.material),
  };

  static Map<String, Object?> _keys(
    DeviceSecrets device,
    KeyMaterial material,
  ) => {
    if (device.sealingSeed case final seed?)
      _sealingSeedField: base64Encode(seed.value),
    if (device.formerSealingSeed case final seed?)
      _formerSealingSeedField: base64Encode(seed.value),
    _signingSeedField: base64Encode(device.signingSeed.value),
    _materialField: base64Encode(material.encoded.value),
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

  Future<Session> begunOf(Object? decoded) async {
    if (decoded case {
      _serverField: final String server,
      _emailField: final String email,
      _requestField: final String request,
      _sealingSeedField: final String sealingSeed,
      _signingSeedField: final String signingSeed,
      _materialField: final String material,
    }) {
      return Session.signedOut(
        begun: NewAccount(
          pair: AddressPair(
            email: EmailAddress(text: email),
            server: ServerAddress(text: server),
          ),
          request: _requestOf(request),
          device: await cipher.deviceSecretsOf(
            sealingSeed: _seed(sealingSeed),
            signingSeed: Bytes.of(base64Decode(signingSeed)),
          ),
          material: _materialOf(material),
        ),
      );
    }
    throw const FormatException("What is kept is no sign-up.");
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
    return Session.signedIn(
      account: Account.fromJson(account),
      device: await cipher.deviceSecretsOf(
        sealingSeed: _seed(sealingSeed),
        formerSealingSeed: _seed(formerSealingSeed),
        signingSeed: Bytes.of(base64Decode(signingSeed)),
      ),
      material: _materialOf(material),
    );
  }

  static CreateAccountRequest _requestOf(String kept) {
    try {
      return CreateAccountRequest.fromBuffer(base64Decode(kept));
    } on InvalidProtocolBufferException catch (_) {
      throw const FormatException("What is kept is no request.");
    }
  }

  static KeyMaterial _materialOf(String kept) =>
      KeyMaterial.decode(Bytes.of(base64Decode(kept))) ??
      (throw const FormatException("What is kept is no key material."));

  static Bytes? _seed(String? kept) =>
      kept == null ? null : Bytes.of(base64Decode(kept));
}
