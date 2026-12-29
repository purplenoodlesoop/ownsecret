import "dart:convert";

import "package:freezed_annotation/freezed_annotation.dart";
import "package:ownsecret/cipher/model/bytes.dart";
import "package:ownsecret/cipher/model/identified.dart";

part "exchange.freezed.dart";
part "exchange.g.dart";

@freezed
abstract class Known with _$Known {
  const factory Known({
    required String email,
    @BytesText() required Bytes identityKey,
    @BytesText() @JsonKey(includeIfNull: false) Bytes? fingerprint,
  }) = _Known;

  const Known._();

  factory Known.of(String email, Identified identity) => Known(
    email: email,
    identityKey: identity.classical,
    fingerprint: identity.fingerprint,
  );

  factory Known.fromJson(Map<String, Object?> json) => _$KnownFromJson(json);

  Identified get identity =>
      Identified(classical: identityKey, fingerprint: fingerprint);
}

@freezed
abstract class Sent with _$Sent {
  const factory Sent({
    required String entryId,
    required String email,
    @BytesText() required Bytes identityKey,
    @BytesText() required Bytes opening,
    @BytesText() @JsonKey(includeIfNull: false) Bytes? fingerprint,
  }) = _Sent;

  const Sent._();

  factory Sent.fromJson(Map<String, Object?> json) => _$SentFromJson(json);

  Identified get identity =>
      Identified(classical: identityKey, fingerprint: fingerprint);

  bool isFor(String entryId, String email) =>
      this.entryId == entryId && this.email == email.toLowerCase();
}

@freezed
abstract class Taken with _$Taken {
  const factory Taken({
    required String entryId,
    required String fromEmail,
    @BytesText() required Bytes ownerIdentityKey,
    @BytesText() required Bytes commitment,
    @BytesText() required Bytes answer,
    @BytesText() @JsonKey(includeIfNull: false) Bytes? ownerFingerprint,
  }) = _Taken;

  const Taken._();

  factory Taken.fromJson(Map<String, Object?> json) => _$TakenFromJson(json);

  Identified get owner =>
      Identified(classical: ownerIdentityKey, fingerprint: ownerFingerprint);

  bool isFor(String entryId, Bytes commitment) =>
      this.entryId == entryId && this.commitment == commitment;
}

class BytesText extends JsonConverter<Bytes, String> {
  const BytesText();

  @override
  Bytes fromJson(String json) => Bytes.of(base64Decode(json));

  @override
  String toJson(Bytes object) => base64Encode(object.value);
}
