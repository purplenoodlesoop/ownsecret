import "dart:convert";
import "dart:typed_data";

import "package:freezed_annotation/freezed_annotation.dart";

part "bytes.freezed.dart";

@Freezed(
  toStringOverride: false,
  copyWith: false,
  map: FreezedMapOptions.none,
  when: FreezedWhenOptions.none,
)
abstract class Bytes with _$Bytes {
  const Bytes._();

  const factory Bytes._held(Uint8List held) = _Bytes;

  factory Bytes(Uint8List source) => Bytes._held(Uint8List.fromList(source));

  factory Bytes.of(List<int> source) => Bytes._held(Uint8List.fromList(source));

  Uint8List get value => Uint8List.fromList(held);

  int get length => held.length;
}

class BytesConverter extends JsonConverter<Bytes, String> {
  const BytesConverter();

  @override
  Bytes fromJson(String json) => Bytes.of(base64Decode(json));

  @override
  String toJson(Bytes object) => base64Encode(object.value);
}
