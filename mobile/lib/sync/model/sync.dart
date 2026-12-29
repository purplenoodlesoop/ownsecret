import "package:freezed_annotation/freezed_annotation.dart";

part "sync.freezed.dart";

@freezed
sealed class Sync with _$Sync {
  const factory Sync.idle() = SyncIdle;

  const factory Sync.live() = SyncLive;

  const factory Sync.lost(String reason) = SyncLost;

  static const silence = Duration(minutes: 1);

  static const longestWait = Duration(seconds: 30);

  static const closedReason = "The server closed the connection.";

  static Duration longer(Duration wait) =>
      wait >= longestWait ? longestWait : wait * 2;
}
