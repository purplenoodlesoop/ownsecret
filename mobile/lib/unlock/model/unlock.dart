import "package:freezed_annotation/freezed_annotation.dart";

part "unlock.freezed.dart";

@freezed
sealed class Unlock with _$Unlock {
  const factory Unlock.locked() = UnlockLocked;

  const factory Unlock.opened() = UnlockOpened;

  const factory Unlock.refused() = UnlockRefused;

  static const absence = Duration(minutes: 1);
}
