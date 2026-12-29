import "package:freezed_annotation/freezed_annotation.dart";
import "package:ownsecret/fill/model/public_suffixes.dart";

part "site.freezed.dart";
part "site.g.dart";

@freezed
abstract class Site with _$Site {
  const factory Site({required String host, @Default(false) bool exact}) =
      _Site;

  const Site._();

  factory Site.fromJson(Map<String, Object?> json) => _$SiteFromJson(json);

  static final _address = RegExp(
    r"^(?:(https?)://)?([a-z0-9.-]+)(?::[0-9]{0,5})?(?:[/?#].*)?$",
  );

  static final _label = RegExp(r"^[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?$");

  static final _number = RegExp(r"^[0-9]+$");

  static final _byte = RegExp(
    r"^(?:0|[1-9][0-9]?|1[0-9][0-9]|2[0-4][0-9]|25[0-5])$",
  );

  static const _longest = 253;

  static const _lastAscii = 0x7f;

  static Site? of(String address, {bool exact = false}) {
    final (:scheme, :host) = _read(address);
    return host == null || scheme == null && !host.contains(".")
        ? null
        : Site(host: host, exact: exact);
  }

  static String? hostOfPage(String address) {
    final (:scheme, :host) = _read(address);
    return scheme == "https" ? host : null;
  }

  bool covers(String pageHost, PublicSuffixes suffixes) =>
      host == pageHost ||
      !exact &&
          !_isNumeric(host) &&
          !_isNumeric(pageHost) &&
          suffixes.registrable(host) != null &&
          suffixes.registrable(host) == suffixes.registrable(pageHost);

  static ({String? scheme, String? host}) _read(String address) {
    final trimmed = address.trim();
    final found = trimmed.codeUnits.any((unit) => unit > _lastAscii)
        ? null
        : _address.firstMatch(trimmed.toLowerCase());
    return (scheme: found?.group(1), host: _host(found?.group(2)));
  }

  static String? _host(String? written) {
    if (written == null) {
      return null;
    }
    final host = written.endsWith(".")
        ? written.substring(0, written.length - 1)
        : written;
    final labels = host.split(".");
    final sound = _isNumeric(host)
        ? labels.length == 4 && labels.every(_byte.hasMatch)
        : labels.every(_label.hasMatch);
    return sound && host.length <= _longest ? host : null;
  }

  static bool _isNumeric(String host) => _number.hasMatch(host.split(".").last);
}
