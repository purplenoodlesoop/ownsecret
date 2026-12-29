import "package:freezed_annotation/freezed_annotation.dart";

part "moving.freezed.dart";

@freezed
sealed class Moving with _$Moving {
  const factory Moving.typing({
    required String server,
    required String links,
    String? error,
    @Default(false) bool moved,
  }) = MovingTyping;

  const factory Moving.working({
    required String server,
    required String links,
  }) = MovingWorking;

  const Moving._();

  static const nothingAnswers =
      "Nothing answers at that address, so nothing was changed.";

  static const doesNotKnow =
      "The server at that address does not know this device, so nothing was "
      "changed. An account moves with its server's data, not without it.";

  static const linksElsewhere =
      "The address for links does not lead to this account's server, so "
      "nothing was changed.";

  String? get error => switch (this) {
    MovingTyping(:final error) => error,
    MovingWorking() => null,
  };

  Moving withServer(String text) => Moving.typing(server: text, links: links);

  Moving withLinks(String text) => Moving.typing(server: server, links: text);

  Moving refusedWith(String reason) =>
      Moving.typing(server: server, links: links, error: reason);

  Moving get done => Moving.typing(server: server, links: links, moved: true);
}
