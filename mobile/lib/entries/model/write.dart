import "package:freezed_annotation/freezed_annotation.dart";

part "write.freezed.dart";

@freezed
sealed class Write with _$Write {
  const factory Write.idle() = WriteIdle;

  const factory Write.working() = WriteWorking;

  const factory Write.failed(String reason) = WriteFailed;
}
