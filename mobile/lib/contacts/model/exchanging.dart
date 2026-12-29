import "dart:convert";

import "package:fast_immutable_collections/fast_immutable_collections.dart";
import "package:freezed_annotation/freezed_annotation.dart";
import "package:ownsecret/cipher/model/bytes.dart";

part "exchanging.freezed.dart";

@freezed
abstract class Exchanging with _$Exchanging {
  const factory Exchanging({
    @Default(ISetConst<String>({})) ISet<String> done,
    String? failure,
  }) = _Exchanging;

  const Exchanging._();

  static String answered(String entryId, Bytes commitment) =>
      "answered ${_step(entryId, commitment)}";

  static String learned(String entryId, Bytes commitment) =>
      "learned ${_step(entryId, commitment)}";

  static String revealed(String entryId, String email, Bytes opening) =>
      "revealed ${_step("$entryId $email", opening)}";

  bool has(String step) => done.contains(step);

  Exchanging withDone(String step) => copyWith(done: done.add(step));

  Exchanging failedWith(String reason) => copyWith(failure: reason);

  Exchanging get forgotten => copyWith(failure: null);

  static String _step(String at, Bytes bytes) =>
      "$at ${base64Encode(bytes.value)}";
}
