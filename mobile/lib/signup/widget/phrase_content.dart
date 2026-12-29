import "package:caffeine/caffeine.dart";
import "package:fast_immutable_collections/fast_immutable_collections.dart";
import "package:flutter/material.dart";
import "package:flutter_caffeine/flutter_caffeine.dart";
import "package:ownsecret/app/widget/dock.dart";
import "package:ownsecret/app/widget/field.dart";
import "package:ownsecret/app/widget/pieces.dart";
import "package:ownsecret/app/widget/reason.dart";
import "package:ownsecret/app/widget/touch_card.dart";
import "package:ownsecret/phrase/model/recovery_phrase.dart";
import "package:ownsecret/signup/model/sign_up.dart";
import "package:ownsecret/signup/store/sign_up.dart";

class PhraseShown extends StatelessWidget {
  const PhraseShown({required this.phrase, super.key});

  final RecoveryPhrase phrase;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      const Remark(
        "These twelve words are the only way back into the account "
        "without another of its devices. Write them down: they are shown "
        "this once and no screen shows them again.",
      ),
      Spaced(
        child: TouchCard(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
          child: Column(
            children: [
              for (final (index, word) in phrase.words.indexed)
                _Word(place: index + 1, word: word),
            ],
          ),
        ),
      ),
    ],
  );
}

class _Word extends StatelessWidget {
  const _Word({required this.place, required this.word});

  final int place;

  final String word;

  @override
  Widget build(BuildContext context) {
    final words = Theme.of(context).textTheme;
    return MergeSemantics(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 5),
        child: Row(
          children: [
            SizedBox(width: 38, child: Text("$place", style: words.bodySmall)),
            Text(word, style: words.titleLarge),
          ],
        ),
      ),
    );
  }
}

class PhraseAsked extends StatelessWidget {
  const PhraseAsked({required this.words, this.error, super.key});

  final IList<AskedWord> words;

  final String? error;

  @override
  Widget build(BuildContext context) {
    final scope = Caffeine.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Remark("Type these words of the phrase back."),
        ...words.map(
          (word) => TypedField(
            label: "Word ${word.position + 1}",
            initial: word.typed,
            onTyped: (text) => signUpWordTyped(
              scope,
              AskedWord(position: word.position, typed: text),
            ),
          ),
        ),
        if (error case final String said) Reason(said),
        QuietButton(
          onPressed: () => signUpWentBack(scope),
          label: "Read the phrase again",
        ),
      ],
    );
  }
}
