import "package:freezed_annotation/freezed_annotation.dart";

part "leaving.freezed.dart";

@freezed
sealed class Leaving with _$Leaving {
  const factory Leaving.here() = LeavingHere;

  const factory Leaving.going() = LeavingGoing;

  const factory Leaving.failed(String reason) = LeavingFailed;
}
