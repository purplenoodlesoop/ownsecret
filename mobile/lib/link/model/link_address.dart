import "dart:convert";
import "dart:math";

import "package:freezed_annotation/freezed_annotation.dart";
import "package:ownsecret/address/model/server_address.dart";
import "package:ownsecret/cipher/model/bytes.dart";
import "package:ownsecret/cipher/model/cipher.dart";

part "link_address.freezed.dart";

@freezed
abstract class LinkAddress with _$LinkAddress {
  const factory LinkAddress({
    required Uri page,
    required String linkId,
    required Bytes secret,
  }) = _LinkAddress;

  const LinkAddress._();

  factory LinkAddress.on(
    ServerAddress server, {
    required String linkId,
    required Bytes secret,
  }) => LinkAddress(page: _pageOf(server.url), linkId: linkId, secret: secret);

  static const marker = "link";

  static const idLength = 16;

  static String mintId(Random random) => Iterable<String>.generate(
    idLength,
    (_) => random.nextInt(256).toRadixString(16).padLeft(2, "0"),
  ).join();

  static LinkAddress? of(Uri address) {
    final parts = address.fragment.split("/");
    if (address.scheme != "https" ||
        parts.length != 3 ||
        parts.first != marker ||
        parts[1].isEmpty) {
      return null;
    }
    final secret = _secretOf(parts[2]);
    return secret == null
        ? null
        : LinkAddress(page: _pageOf(address), linkId: parts[1], secret: secret);
  }

  ServerAddress get server =>
      ServerAddress(text: page.replace(path: "").toString());

  String get text => page
      .replace(
        fragment: [
          marker,
          linkId,
          base64Url.encode(secret.value).replaceAll("=", ""),
        ].join("/"),
      )
      .toString();

  static Uri _pageOf(Uri address) => Uri(
    scheme: address.scheme,
    host: address.host,
    port: address.hasPort ? address.port : null,
    path: "/",
  );

  static Bytes? _secretOf(String written) {
    try {
      final decoded = base64Url.decode(base64Url.normalize(written));
      return decoded.length == Cipher.keyLength ? Bytes.of(decoded) : null;
    } on FormatException catch (_) {
      return null;
    }
  }
}
