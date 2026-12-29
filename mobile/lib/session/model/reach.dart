import "package:freezed_annotation/freezed_annotation.dart";

part "reach.freezed.dart";

@freezed
sealed class Reach with _$Reach {
  const factory Reach.untried() = ReachUntried;

  const factory Reach.reachable() = ReachReachable;

  const factory Reach.unreachable(String reason) = ReachUnreachable;

  const factory Reach.unrecognised(String reason) = ReachUnrecognised;

  const Reach._();

  static const untriedReason = "Not connected to the server yet.";

  String get reason => switch (this) {
    ReachUntried() || ReachReachable() => untriedReason,
    ReachUnreachable(:final reason) => reason,
    ReachUnrecognised(:final reason) => reason,
  };
}

@freezed
sealed class AccountChanges with _$AccountChanges {
  const factory AccountChanges.allowed() = ChangesAllowed;

  const factory AccountChanges.blocked(String reason) = ChangesBlocked;
}
