import "package:freezed_annotation/freezed_annotation.dart";
import "package:ownsecret/phrase/model/recovery_phrase.dart";

part "recovery.freezed.dart";

@freezed
sealed class Recovery with _$Recovery {
  const Recovery._();

  const factory Recovery.typing({
    @Default("") String server,
    @Default("") String words,
    String? error,
  }) = RecoveryTyping;

  const factory Recovery.working({
    required String server,
    required String words,
  }) = RecoveryWorking;

  bool get isReady => switch (this) {
    RecoveryTyping(:final words) => PhraseResult.isPhrase(words),
    RecoveryWorking() => false,
  };

  Recovery withServer(String text) => switch (this) {
    RecoveryTyping(:final words) => Recovery.typing(server: text, words: words),
    RecoveryWorking() => this,
  };

  Recovery withWords(String text) => switch (this) {
    RecoveryTyping(:final server) => Recovery.typing(
      server: server,
      words: text,
    ),
    RecoveryWorking() => this,
  };

  Recovery refusedWith(String reason) => switch (this) {
    RecoveryTyping(:final server, :final words) => Recovery.typing(
      server: server,
      words: words,
      error: reason,
    ),
    RecoveryWorking(:final server, :final words) => Recovery.typing(
      server: server,
      words: words,
      error: reason,
    ),
  };
}
