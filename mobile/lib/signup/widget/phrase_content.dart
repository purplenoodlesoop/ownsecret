import "package:caffeine/caffeine.dart";
import "package:fast_immutable_collections/fast_immutable_collections.dart";
import "package:flutter/material.dart";
import "package:flutter_caffeine/flutter_caffeine.dart";
import "package:ownsecret/address/model/pair.dart";
import "package:ownsecret/app/theme.dart";
import "package:ownsecret/app/widget/dock.dart";
import "package:ownsecret/app/widget/pieces.dart";
import "package:ownsecret/app/widget/reason.dart";
import "package:ownsecret/phrase/model/recovery_phrase.dart";
import "package:ownsecret/phrase/widget/word_chip.dart";
import "package:ownsecret/phrase/widget/words_field.dart";
import "package:ownsecret/signup/model/setback.dart";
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
        "Write these twelve words down, in their order. They are the only way "
        "back into the account without another of its devices, and no screen "
        "shows them again.",
      ),
      Spaced(
        child: Wrap(
          spacing: Space.between.size,
          runSpacing: Space.between.size,
          children: [
            for (final (place, word) in phrase.words.indexed)
              MergeSemantics(
                child: WordChip(place: place, word: word, size: ChipSize.shown),
              ),
          ],
        ),
      ),
    ],
  );
}

class PhraseAsked extends StatelessWidget {
  const PhraseAsked({required this.words, this.setback, super.key});

  final IList<AskedWord> words;

  final Setback? setback;

  @override
  Widget build(BuildContext context) {
    final scope = Caffeine.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Remark(
          "Four of the words, from what you wrote down, and the account is "
          "yours.",
        ),
        WordsField(
          places: words.map((word) => word.position).toIList(),
          initial: words.map((word) => word.typed).toIList(),
          onGiven: (given) {
            for (final (index, word) in words.indexed) {
              signUpWordTyped(
                scope,
                AskedWord(
                  position: word.position,
                  typed: given.getOrNull(index) ?? "",
                ),
              );
            }
          },
          outcome: switch (setback) {
            null => null,
            Setback(:final said) => Reason(said),
          },
        ),
        QuietButton(
          onPressed: () => signUpWentBack(scope),
          label: "Read the phrase again",
        ),
      ],
    );
  }
}

class AccountAwaited extends StatelessWidget {
  const AccountAwaited({required this.pair, this.setback, super.key});

  final AddressPair pair;

  final Setback? setback;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      Remark(
        "You wrote the twelve words of ${pair.email.text} down, and its "
        "account on ${pair.server.url.host} was being made when the app was "
        "closed or locked. It goes on from there, with the same words.",
      ),
      switch (setback) {
        null => const Working(said: "Making the account…"),
        Setback(:final said) => Reason(said),
      },
    ],
  );
}
