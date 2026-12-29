import "dart:typed_data";

import "package:base32/base32.dart";
import "package:fast_immutable_collections/fast_immutable_collections.dart";
import "package:freezed_annotation/freezed_annotation.dart";
import "package:otp/otp.dart";
import "package:ownsecret/cipher/model/entry_content.dart";
import "package:ownsecret/transfer/model/keepass_naming.dart";

part "one_time_code.freezed.dart";

@Freezed(toStringOverride: false)
abstract class OneTimeCode with _$OneTimeCode {
  const factory OneTimeCode({
    required String secret,
    required Algorithm algorithm,
    required int digits,
    required int period,
  }) = _OneTimeCode;

  const OneTimeCode._();

  static OneTimeCode? made({
    required String secret,
    Algorithm algorithm = Algorithm.SHA1,
    int digits = usualDigits,
    int period = usualPeriod,
  }) {
    final plain = secret
        .replaceAll(_between, "")
        .replaceFirst(_padding, "")
        .toUpperCase();
    return _letters.hasMatch(plain) &&
            plain.length >= _fewestLetters &&
            digits >= usualDigits &&
            digits <= mostDigits &&
            period > 0
        ? OneTimeCode(
            secret: plain,
            algorithm: algorithm,
            digits: digits,
            period: period,
          )
        : null;
  }

  static OneTimeCode? ofBytes(
    List<int> secret, {
    Algorithm algorithm = Algorithm.SHA1,
    int digits = usualDigits,
    int period = usualPeriod,
  }) => made(
    secret: base32.encode(Uint8List.fromList(secret)),
    algorithm: algorithm,
    digits: digits,
    period: period,
  );

  static OneTimeCode? of(EntryField field) => switch (field) {
    EntryText(:final value) when value.trimLeft().startsWith(_scheme) =>
      ofAddress(value.trim()),
    EntryText(:final value) when field.holdsCode => made(secret: value),
    EntryText() || EntryImage() => null,
  };

  static OneTimeCode? ofAddress(String address) {
    final uri = Uri.tryParse(address);
    if (uri == null || uri.scheme != "otpauth" || uri.host != "totp") {
      return null;
    }
    final asked = _queryOf(uri);
    final algorithm = algorithmOf(asked["algorithm"] ?? "SHA1");
    final digits = int.tryParse(asked["digits"] ?? "$usualDigits");
    final period = int.tryParse(asked["period"] ?? "$usualPeriod");
    return algorithm == null || digits == null || period == null
        ? null
        : made(
            secret: asked["secret"] ?? "",
            algorithm: algorithm,
            digits: digits,
            period: period,
          );
  }

  static Algorithm? algorithmOf(String name) =>
      switch (name.toUpperCase().replaceAll(_punctuation, "")) {
        "SHA1" || "HMACSHA1" => Algorithm.SHA1,
        "SHA256" || "HMACSHA256" => Algorithm.SHA256,
        "SHA512" || "HMACSHA512" => Algorithm.SHA512,
        _ => null,
      };

  static Map<String, String> _queryOf(Uri uri) {
    try {
      return uri.queryParameters;
    } on FormatException catch (_) {
      return const {};
    }
  }

  static const fieldKey = "One-time code";

  static const usualDigits = 6;

  static const mostDigits = 8;

  static const usualPeriod = 30;

  static const _scheme = "otpauth://";

  static const _fewestLetters = 8;

  static final _letters = RegExp(r"^[A-Z2-7]+$");

  static final _between = RegExp(r"[\s-]");

  static final _padding = RegExp(r"=+$");

  static final _punctuation = RegExp("[^A-Z0-9]");

  String at(DateTime moment) => OTP.generateTOTPCodeString(
    secret,
    moment.millisecondsSinceEpoch,
    length: digits,
    interval: period,
    algorithm: algorithm,
    isGoogle: true,
  );

  int secondsLeft(DateTime moment) =>
      period - moment.millisecondsSinceEpoch ~/ 1000 % period;

  String addressFor(String label) => Uri(
    scheme: "otpauth",
    host: "totp",
    path: label.isEmpty ? "OwnSecret" : label,
    queryParameters: {
      "secret": secret,
      if (algorithm != Algorithm.SHA1) "algorithm": algorithm.name,
      if (digits != usualDigits) "digits": "$digits",
      if (period != usualPeriod) "period": "$period",
    },
  ).toString();
}

extension CodeNaming on EntryField {
  static const _codes = ISetConst({
    "onetimecode",
    "onetimepassword",
    "otp",
    "totp",
    "totpseed",
    "totpsecret",
    "2fa",
    "2facode",
    "2fasecret",
    "authenticator",
    "authenticatorkey",
    "одноразовыйкод",
    "одноразовыйпароль",
  });

  bool get holdsCode => switch (this) {
    final EntryText text => _codes.contains(text.plainKey),
    EntryImage() => false,
  };
}
