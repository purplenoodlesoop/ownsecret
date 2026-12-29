import "package:freezed_annotation/freezed_annotation.dart";
import "package:ownsecret/cipher/model/bytes.dart";

part "join_reached.freezed.dart";

@freezed
abstract class JoinReached with _$JoinReached {
  const factory JoinReached({
    required Bytes transcript,
    required Bytes answer,
    required Bytes agreed,
    required String code,
  }) = _JoinReached;
}
