import "dart:convert";
import "dart:typed_data";

import "package:base32/base32.dart";
import "package:fast_immutable_collections/fast_immutable_collections.dart";
import "package:ownsecret/cipher/model/entry_content.dart";
import "package:ownsecret/codes/model/one_time_code.dart";

extension KeepassCodes on IList<EntryText> {
  static const _timed = "TimeOtp-";

  static const _seed = "TOTP Seed";

  static const _settings = "TOTP Settings";

  static const _address = "otp";

  IList<EntryText> withCodes(String label) =>
      _timedCode(label) ?? _seededCode(label) ?? _queriedCode(label) ?? this;

  String? _value(String key) =>
      where((one) => one.key == key).firstOrNull?.value.trim();

  IList<EntryText> _inPlaceOf(
    bool Function(EntryText one) isMeant,
    OneTimeCode code,
    String label,
  ) {
    final at = indexWhere(isMeant);
    return where((one) => !isMeant(one)).toIList().insert(
      at,
      EntryText(key: OneTimeCode.fieldKey, value: code.addressFor(label)),
    );
  }

  IList<EntryText>? _timedCode(String label) {
    final algorithm = OneTimeCode.algorithmOf(
      _value("${_timed}Algorithm") ?? "HMAC-SHA-1",
    );
    final digits = int.tryParse(_value("${_timed}Length") ?? "6");
    final period = int.tryParse(_value("${_timed}Period") ?? "30");
    final secret = _timedSecret();
    if (algorithm == null ||
        digits == null ||
        period == null ||
        secret == null) {
      return null;
    }
    final code = OneTimeCode.made(
      secret: secret,
      algorithm: algorithm,
      digits: digits,
      period: period,
    );
    return code == null
        ? null
        : _inPlaceOf((one) => one.key.startsWith(_timed), code, label);
  }

  String? _timedSecret() {
    const key = "${_timed}Secret";
    try {
      return switch ((
        _value("$key-Base32"),
        _value("$key-Hex"),
        _value("$key-Base64"),
        _value(key),
      )) {
        (final String letters, _, _, _) => letters,
        (_, final String hex, _, _) => base32.encodeHexString(
          hex.replaceAll(RegExp(r"\s"), ""),
        ),
        (_, _, final String base64, _) => base32.encode(
          Uint8List.fromList(base64Decode(base64)),
        ),
        (_, _, _, final String text) => base32.encode(
          Uint8List.fromList(utf8.encode(text)),
        ),
        _ => null,
      };
    } on Object catch (_) {
      return null;
    }
  }

  IList<EntryText>? _seededCode(String label) {
    final seed = _value(_seed);
    final settings = (_value(_settings) ?? "30;6").split(";");
    final period = int.tryParse(settings.first);
    final digits = int.tryParse(settings.elementAtOrNull(1) ?? "");
    if (seed == null || period == null || digits == null) {
      return null;
    }
    final code = OneTimeCode.made(secret: seed, digits: digits, period: period);
    return code == null
        ? null
        : _inPlaceOf(
            (one) => one.key == _seed || one.key == _settings,
            code,
            label,
          );
  }

  IList<EntryText>? _queriedCode(String label) {
    final query = _value(_address);
    if (query == null || !query.startsWith("key=")) {
      return null;
    }
    final asked = Uri.splitQueryString(query);
    final algorithm = OneTimeCode.algorithmOf(asked["otpHashMode"] ?? "SHA1");
    final digits = int.tryParse(asked["size"] ?? "6");
    final period = int.tryParse(asked["step"] ?? "30");
    if ((asked["type"] ?? "Totp").toLowerCase() != "totp" ||
        algorithm == null ||
        digits == null ||
        period == null) {
      return null;
    }
    final code = OneTimeCode.made(
      secret: asked["key"] ?? "",
      algorithm: algorithm,
      digits: digits,
      period: period,
    );
    return code == null
        ? null
        : _inPlaceOf((one) => one.key == _address, code, label);
  }
}
