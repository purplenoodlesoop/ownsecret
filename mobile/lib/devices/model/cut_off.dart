import "package:freezed_annotation/freezed_annotation.dart";

part "cut_off.freezed.dart";

@freezed
sealed class CutOff with _$CutOff {
  const CutOff._();

  const factory CutOff.none() = CutOffNone;

  const factory CutOff.asking({
    required String deviceId,
    required String name,
    @Default("") String words,
    String? error,
  }) = CutOffAsking;

  const factory CutOff.working({
    required String deviceId,
    required String name,
  }) = CutOffWorking;

  CutOff withWords(String text) => switch (this) {
    CutOffAsking(:final deviceId, :final name) => CutOff.asking(
      deviceId: deviceId,
      name: name,
      words: text,
    ),
    CutOffNone() || CutOffWorking() => this,
  };

  CutOff refusedWith(String reason) => switch (this) {
    CutOffAsking(:final deviceId, :final name, :final words) => CutOff.asking(
      deviceId: deviceId,
      name: name,
      words: words,
      error: reason,
    ),
    CutOffWorking(:final deviceId, :final name) => CutOff.asking(
      deviceId: deviceId,
      name: name,
      error: reason,
    ),
    CutOffNone() => this,
  };
}
