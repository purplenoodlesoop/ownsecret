import "package:freezed_annotation/freezed_annotation.dart";

part "setback.freezed.dart";

@freezed
sealed class Setback with _$Setback {
  const factory Setback.otherWords() = SetbackOtherWords;

  const factory Setback.passing(String reason) = SetbackPassing;

  const factory Setback.unanswered(String reason) = SetbackUnanswered;

  const factory Setback.lasting(String reason) = SetbackLasting;

  const Setback._();

  String get said => switch (this) {
    SetbackOtherWords() => "Those are not the words of the phrase.",
    SetbackPassing(:final reason) =>
      "$reason The words you wrote down stay good.",
    SetbackUnanswered(:final reason) =>
      "$reason The account may have been made all the same. Keep the words: "
          "the app goes on by itself once it reaches the server, or when you "
          "try again.",
    SetbackLasting(:final reason) =>
      "$reason No account was made, and the words you wrote down open "
          "nothing.",
  };
}
