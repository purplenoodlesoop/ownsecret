import "package:caffeine/caffeine.dart";
import "package:fast_immutable_collections/fast_immutable_collections.dart";
import "package:flutter/material.dart";
import "package:flutter_caffeine/flutter_caffeine.dart";
import "package:ownsecret/app/widget/field.dart";
import "package:ownsecret/app/widget/reason.dart";
import "package:ownsecret/phrase/model/recovery_phrase.dart";
import "package:ownsecret/signup/model/sign_up.dart";
import "package:ownsecret/signup/store/sign_up.dart";

class PhraseShown extends StatelessWidget {
  const PhraseShown({required this.phrase, super.key});

  final RecoveryPhrase phrase;

  @override
  Widget build(BuildContext context) => ListView(
    padding: const EdgeInsets.all(24),
    children: [
      const Text(
        "These twelve words are the only way back into the account "
        "without another of its devices. Write them down: they are shown "
        "this once and no screen shows them again.",
      ),
      const SizedBox(height: 16),
      for (final (index, word) in phrase.words.indexed)
        ListTile(dense: true, leading: Text("${index + 1}"), title: Text(word)),
      const SizedBox(height: 16),
      FilledButton(
        onPressed: () => signUpPhraseKept(Caffeine.of(context)),
        child: const Text("I have written them down"),
      ),
    ],
  );
}

class PhraseAsked extends StatelessWidget {
  const PhraseAsked({required this.words, this.error, super.key});

  final IList<AskedWord> words;

  final String? error;

  @override
  Widget build(BuildContext context) {
    final scope = Caffeine.of(context);
    return ListView(
      padding: const EdgeInsets.all(24),
      children: [
        const Text("Type these words of the phrase back."),
        const SizedBox(height: 8),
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
        const SizedBox(height: 8),
        FilledButton(
          onPressed: () => signUpConfirmed(scope),
          child: const Text("Make the account"),
        ),
        TextButton(
          onPressed: () => signUpWentBack(scope),
          child: const Text("Read the phrase again"),
        ),
      ],
    );
  }
}
