import "dart:math";

import "package:fast_immutable_collections/fast_immutable_collections.dart";
import "package:freezed_annotation/freezed_annotation.dart";
import "package:ownsecret/phrase/model/wordlist.dart";

part "recovery_phrase.freezed.dart";

@freezed
abstract class RecoveryPhrase with _$RecoveryPhrase {
  const RecoveryPhrase._();

  const factory RecoveryPhrase({required IList<String> words}) =
      _RecoveryPhrase;

  factory RecoveryPhrase.mint(Random random) => RecoveryPhrase(
    words: IList<String>(
      Iterable<String>.generate(
        wordCount,
        (_) => Wordlist.english.pick(random),
      ),
    ),
  );

  static const wordCount = 12;

  static const askedCount = 4;

  static IList<int> positionsToAsk(Random random) =>
      _positions(random, const ISetConst({})).toIList().sort();

  static ISet<int> _positions(Random random, ISet<int> chosen) =>
      chosen.length < askedCount
      ? _positions(random, chosen.add(random.nextInt(wordCount)))
      : chosen;

  String get text => words.join(" ");
}

enum PhraseProblem {
  wrongLength("A recovery phrase is twelve words."),
  unknownWord("One of those is not a word of a phrase.");

  const PhraseProblem(this.refusal);

  final String refusal;
}

@freezed
sealed class PhraseResult with _$PhraseResult {
  const factory PhraseResult.accepted(RecoveryPhrase phrase) = PhraseAccepted;

  const factory PhraseResult.refused(PhraseProblem problem) = PhraseRefused;

  static bool isPhrase(String raw) => PhraseResult.parse(raw) is PhraseAccepted;

  factory PhraseResult.parse(String raw) {
    final words = raw
        .toLowerCase()
        .split(RegExp(r"\s+"))
        .where((word) => word.isNotEmpty)
        .toIList();
    if (words.length != RecoveryPhrase.wordCount) {
      return const PhraseResult.refused(PhraseProblem.wrongLength);
    }
    if (words.any((word) => !Wordlist.english.holds(word))) {
      return const PhraseResult.refused(PhraseProblem.unknownWord);
    }
    return PhraseResult.accepted(RecoveryPhrase(words: words));
  }
}
