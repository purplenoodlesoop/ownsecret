import "package:freezed_annotation/freezed_annotation.dart";

part "readiness.freezed.dart";

@freezed
sealed class Readiness with _$Readiness {
  const factory Readiness.ready() = ReadinessReady;

  const factory Readiness.refused(String reason) = ReadinessRefused;
}
