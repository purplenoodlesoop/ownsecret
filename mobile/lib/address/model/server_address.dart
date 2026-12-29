import "package:freezed_annotation/freezed_annotation.dart";

part "server_address.freezed.dart";
part "server_address.g.dart";

@freezed
abstract class ServerAddress with _$ServerAddress {
  const ServerAddress._();

  const factory ServerAddress({required String text}) = _ServerAddress;

  factory ServerAddress.fromJson(Map<String, Object?> json) =>
      _$ServerAddressFromJson(json);

  Uri get url => Uri.parse(text);

  bool reaches(ServerAddress other) => url.origin == other.url.origin;
}

enum ServerAddressProblem {
  notAUrl("A server address is an https URL, like https://example.org."),
  notHttps("A server address has to be https."),
  noHost("That address names no server.");

  const ServerAddressProblem(this.refusal);

  final String refusal;
}

@freezed
sealed class ServerAddressResult with _$ServerAddressResult {
  const factory ServerAddressResult.accepted(ServerAddress address) =
      ServerAddressAccepted;

  const factory ServerAddressResult.refused(ServerAddressProblem problem) =
      ServerAddressRefused;

  factory ServerAddressResult.parse(String raw) {
    final trimmed = raw.trim();
    final url = Uri.tryParse(trimmed);
    if (url == null || !url.hasScheme) {
      return const ServerAddressResult.refused(ServerAddressProblem.notAUrl);
    }
    if (url.scheme != "https") {
      return const ServerAddressResult.refused(ServerAddressProblem.notHttps);
    }
    if (url.host.isEmpty) {
      return const ServerAddressResult.refused(ServerAddressProblem.noHost);
    }
    return ServerAddressResult.accepted(ServerAddress(text: trimmed));
  }
}
