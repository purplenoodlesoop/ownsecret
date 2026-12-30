import "package:freezed_annotation/freezed_annotation.dart";

part "browser_kept.freezed.dart";
part "browser_kept.g.dart";

@freezed
abstract class BrowserKept with _$BrowserKept {
  const factory BrowserKept({
    required String credential,
    required String salt,
    required String wrappedSeed,
    required String sealingKey,
    String? session,
    String? begun,
    String? device,
  }) = _BrowserKept;

  factory BrowserKept.fromJson(Map<String, Object?> json) =>
      _$BrowserKeptFromJson(json);

  const BrowserKept._();

  BrowserKept holding(String sealed, {required String device}) =>
      copyWith(session: sealed, device: device, begun: null);

  bool isOf(String deviceId) =>
      device == deviceId || device == null && session != null;
}
