import "package:auto_route/auto_route.dart";
import "package:caffeine/caffeine.dart";
import "package:flutter/material.dart";
import "package:flutter_caffeine/flutter_caffeine.dart";
import "package:ownsecret/app/widget/field.dart";
import "package:ownsecret/app/widget/reason.dart";
import "package:ownsecret/phrase/model/recognition.dart";
import "package:ownsecret/phrase/store/recognition.dart";

@RoutePage()
class PhraseCheckScreen extends StatelessWidget {
  const PhraseCheckScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final scope = Caffeine.of(context);
    return PopScope(
      onPopInvokedWithResult: (_, _) => phraseCheckLeft(scope),
      child: Scaffold(
        appBar: AppBar(title: const Text("Check the recovery phrase")),
        body: const _Asking(),
      ),
    );
  }
}

class _Asking extends StatelessWidget {
  const _Asking();

  @override
  Widget build(BuildContext context) {
    final scope = Caffeine.of(context);
    final held = context.state(recognition);
    return ListView(
      padding: const EdgeInsets.all(24),
      children: [
        TypedField(
          label: "The twelve words",
          initial: held.words,
          onTyped: (text) => phraseCheckTyped(scope, text),
        ),
        switch (held.answer) {
          Answer.theAccounts => _Said(Answer.theAccounts.said),
          Answer.notTheAccounts => Reason(Answer.notTheAccounts.said),
          null => const SizedBox.shrink(),
        },
        const SizedBox(height: 8),
        FilledButton(
          onPressed: () => phraseCheckSubmitted(scope),
          child: const Text("Check"),
        ),
      ],
    );
  }
}

class _Said extends StatelessWidget {
  const _Said(this.text);

  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 8),
    child: Text(text),
  );
}
