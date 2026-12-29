import "dart:math";

import "package:flutter_test/flutter_test.dart";
import "package:ownsecret/phrase/model/recovery_phrase.dart";
import "package:ownsecret/phrase/model/wordlist.dart";

void main() {
  group("a recovery phrase", () {
    test("is twelve words from the list", () {
      final phrase = RecoveryPhrase.mint(Random(7));
      expect(phrase.words.length, RecoveryPhrase.wordCount);
      expect(phrase.words.every(Wordlist.english.holds), isTrue);
    });

    test("reads back from what was shown", () {
      final phrase = RecoveryPhrase.mint(Random(11));
      expect(PhraseResult.parse(phrase.text), PhraseResult.accepted(phrase));
    });

    test("ignores case and spacing in what was typed", () {
      final phrase = RecoveryPhrase.mint(Random(13));
      expect(
        PhraseResult.parse(
          "  ${phrase.text.toUpperCase().replaceAll(" ", "   ")} ",
        ),
        PhraseResult.accepted(phrase),
      );
    });

    test("is refused when it is not twelve words", () {
      expect(
        PhraseResult.parse("abandon ability able"),
        const PhraseResult.refused(PhraseProblem.wrongLength),
      );
    });

    test("is refused when a word is not on the list", () {
      final words = RecoveryPhrase.mint(Random(17)).words.put(0, "notaword");
      expect(
        PhraseResult.parse(words.join(" ")),
        const PhraseResult.refused(PhraseProblem.unknownWord),
      );
    });

    test("is drawn from the whole list", () {
      expect(Wordlist.english.words.length, 2048);
      expect(
        Wordlist.english.words.toSet().length,
        Wordlist.english.words.length,
      );
    });
  });
}
