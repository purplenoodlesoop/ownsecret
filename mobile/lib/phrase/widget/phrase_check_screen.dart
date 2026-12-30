import "package:auto_route/auto_route.dart";
import "package:caffeine/caffeine.dart";
import "package:fast_immutable_collections/fast_immutable_collections.dart";
import "package:flutter/material.dart";
import "package:flutter_caffeine/flutter_caffeine.dart";
import "package:ownsecret/app/widget/card_page.dart";
import "package:ownsecret/app/widget/dock.dart";
import "package:ownsecret/app/widget/notice.dart";
import "package:ownsecret/app/widget/pieces.dart";
import "package:ownsecret/app/widget/reason.dart";
import "package:ownsecret/phrase/model/recognition.dart";
import "package:ownsecret/phrase/model/recovery_phrase.dart";
import "package:ownsecret/phrase/store/recognition.dart";
import "package:ownsecret/phrase/widget/words_field.dart";

@RoutePage()
class PhraseCheckScreen extends StatelessWidget {
  const PhraseCheckScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final scope = Caffeine.of(context);
    return PopScope(
      onPopInvokedWithResult: (_, _) => phraseCheckLeft(scope),
      child: const _Asking(),
    );
  }
}

class _Asking extends StatelessWidget {
  const _Asking();

  @override
  Widget build(BuildContext context) {
    final scope = Caffeine.of(context);
    final held = context.state(recognition);
    return CardPage(
      title: "Twelve words",
      dock: [
        RoundButton.close(onPressed: () => Navigator.of(context).maybePop()),
        PillButton(
          onPressed: PhraseResult.isPhrase(held.words)
              ? () => phraseCheckSubmitted(scope)
              : null,
          label: "Check",
          weight: Weight.leading,
        ),
      ],
      children: [
        const Remark(
          "Give them as you wrote them down, to see whether they are this "
          "account's. They are used for this one check and not kept.",
        ),
        WordsField(
          initial: held.words.split(" ").lock,
          onGiven: (given) => phraseCheckTyped(scope, given.join(" ")),
          outcome: switch (held.answer) {
            Answer.theAccounts => Notice(message: Answer.theAccounts.said),
            Answer.notTheAccounts => Reason(Answer.notTheAccounts.said),
            null => null,
          },
        ),
      ],
    );
  }
}
