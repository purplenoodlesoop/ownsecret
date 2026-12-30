import "package:freezed_annotation/freezed_annotation.dart";

part "call_failure.freezed.dart";

@freezed
sealed class CallFailure with _$CallFailure implements Exception {
  const factory CallFailure.unreachable(String reason) = CallUnreachable;

  const factory CallFailure.refused(
    String reason, {
    @Default(false) bool isLasting,
  }) = CallRefused;

  static const unreachableReason = "Cannot reach the server.";

  static const refusedReason = "The server refused that.";

  static const unrecognisedReason =
      "This server does not recognise this device. Nothing was erased here, "
      "and the app goes on trying. The clock of this device or of the server "
      "may be wrong, or the server may have lost what it held.";

  static String unforeseen(Object error) =>
      "Something in the app failed (${error.runtimeType}). Try again; if it "
      "fails again, the fault is the app's and not yours.";
}
