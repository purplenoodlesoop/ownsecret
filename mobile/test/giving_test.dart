import "dart:math";

import "package:fast_immutable_collections/fast_immutable_collections.dart";
import "package:flutter_test/flutter_test.dart";
import "package:ownsecret/phrase/model/giving.dart";
import "package:ownsecret/phrase/model/recovery_phrase.dart";
import "package:ownsecret/phrase/model/wordlist.dart";

void main() {
  final none = Giving(places: Giving.everyPlace);
  final phrase = RecoveryPhrase.mint(Random(5));
  final words = phrase.words;

  test("the words come out as they went in, typed one by one", () {
    final given = words.fold(none, (held, word) => held.heard("$word "));
    expect(given.isWhole, isTrue);
    expect(given.answers, words);
  });

  test("the first four letters of any word are enough", () {
    for (final word in Wordlist.english.words) {
      final letters = word.substring(0, min(4, word.length));
      expect(none.heard("$letters ").words, [word]);
    }
  });

  test("a word that begins others is taken as it is, and one that only "
      "begins them is not", () {
    expect(none.heard("act ").words, ["act"]);
    final unsure = none.heard("ac ");
    expect(unsure.words, isEmpty);
    expect(unsure.typed, "ac");
    expect(unsure.said, isNotNull);
  });

  test("all twelve are pasted, whatever stands between them", () {
    final numbered = [
      for (final (at, word) in words.indexed) "${at + 1}. $word",
    ];
    for (final pasted in [
      words.join(" "),
      words.join("\n"),
      words.join(", "),
      "\u{FEFF}  ${words.join("\u00A0\t")}\r\n",
      numbered.join("\n"),
      numbered.join("; "),
      phrase.text.toUpperCase(),
    ]) {
      final given = none.heard("legal ").heard(pasted);
      expect(given.isWhole, isTrue, reason: pasted);
      expect(given.answers, words, reason: pasted);
      expect(given.clipping, Clipping.held);
    }
  });

  test("some that are pasted go on from where one is", () {
    final given = none
        .heard("${words.first} ")
        .heard(words.skip(1).take(5).join(" "));
    expect(given.words, words.take(6));
    expect(given.at, 6);
  });

  test("what is no phrase is not taken from the clipboard", () {
    for (final other in [
      null,
      "",
      "hunter2",
      "https://example.org/some-page?of=mine",
      "${words.join(" ")} ${words.first}",
    ]) {
      final given = none.pasted(other);
      expect(given.words, isEmpty, reason: other);
      expect(given.typed, isEmpty, reason: other);
      expect(given.said, isNotNull, reason: other);
    }
  });

  test("wrong words among those pasted are asked for one after another", () {
    final wrong = words.put(2, "zzqa").put(7, "qqzb");
    final first = none.heard(wrong.join(" "));
    expect((first.changed, first.typed, first.isStrange), (2, "zzqa", true));
    final second = first.given(words[2]);
    expect((second.changed, second.typed), (7, "qqzb"));
    final whole = second.given(words[7]);
    expect(whole.isWhole, isTrue);
    expect(whole.answers, words);
  });

  test("a wrong word is not taken, and what it may have meant is known", () {
    final wrong = none.heard("thnak ");
    expect(wrong.words, isEmpty);
    expect(wrong.isStrange, isTrue);
    expect(Wordlist.english.nearTo("thnak").first, "thank");
    expect(Wordlist.english.nearTo("recieve").first, "receive");
    expect(Wordlist.english.nearTo("xqzxqzxqz"), isEmpty);
  });

  test("the last one is taken back, and all others stay", () {
    final given = none.heard(words.take(3).join(" "));
    expect(
      (given.back.typed, given.back.words),
      (words[2], words.take(2).toIList()),
    );
    expect(none.back, none);
  });

  test("a word is changed at its place, or left as it was", () {
    final given = none.heard(words.join(" "));
    final open = given.changing(4);
    expect(open.typed, words[4]);
    expect(open.heard("").left.answers, words);
    final changed = open.heard("zoo ");
    expect(changed.isWhole, isTrue);
    expect(changed.answers, words.put(4, "zoo"));
  });

  test("a phrase without one that is being changed is not whole", () {
    final open = none.heard(words.join(" ")).changing(4).heard("");
    expect(PhraseResult.isPhrase(open.answers.join(" ")), isFalse);
  });

  test("the places that are asked for are picked from a whole phrase", () {
    final asked = Giving(places: [1, 4, 6, 11].lock);
    expect(asked.heard(phrase.text).answers, [
      words[1],
      words[4],
      words[6],
      words[11],
    ]);
  });

  test("no word is told by what it is printed as", () {
    expect("${none.heard(phrase.text)}", isNot(contains(words.first)));
  });
}
