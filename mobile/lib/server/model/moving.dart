import "package:freezed_annotation/freezed_annotation.dart";

part "moving.freezed.dart";

@freezed
sealed class Moving with _$Moving {
  const factory Moving.typing({
    required String server,
    String? error,
    @Default(false) bool moved,
  }) = MovingTyping;

  const factory Moving.working({required String server}) = MovingWorking;

  const Moving._();

  static const nothingAnswers =
      "Nothing answers at that address, so nothing was changed.";

  static const doesNotKnow =
      "The server at that address does not know this device, so nothing was "
      "changed. An account moves with its server's data, not without it.";

  String? get error => switch (this) {
    MovingTyping(:final error) => error,
    MovingWorking() => null,
  };

  Moving withServer(String text) => Moving.typing(server: text);

  Moving refusedWith(String reason) =>
      Moving.typing(server: server, error: reason);

  Moving get done => Moving.typing(server: server, moved: true);
}
