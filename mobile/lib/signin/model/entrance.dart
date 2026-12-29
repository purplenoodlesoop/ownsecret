import "package:freezed_annotation/freezed_annotation.dart";

part "entrance.freezed.dart";

@freezed
sealed class Entrance with _$Entrance {
  const factory Entrance.signingIn() = EntranceSigningIn;

  const factory Entrance.signingUp() = EntranceSigningUp;

  const factory Entrance.joining() = EntranceJoining;

  const factory Entrance.recovering() = EntranceRecovering;
}
