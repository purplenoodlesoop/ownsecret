import "package:freezed_annotation/freezed_annotation.dart";

part "recognition.freezed.dart";

enum Answer {
  theAccounts("These are this account's twelve words."),
  notTheAccounts("Those are not this account's twelve words.");

  const Answer(this.said);

  final String said;
}

@freezed
abstract class Recognition with _$Recognition {
  const factory Recognition({@Default("") String words, Answer? answer}) =
      _Recognition;

  const Recognition._();

  Recognition withWords(String text) => Recognition(words: text);

  Recognition answered(Answer given) =>
      Recognition(words: words, answer: given);
}
