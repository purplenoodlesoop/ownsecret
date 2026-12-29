import "package:caffeine/caffeine.dart";
import "package:flutter/material.dart";
import "package:flutter_caffeine/flutter_caffeine.dart";
import "package:ownsecret/app/widget/card_page.dart";
import "package:ownsecret/app/widget/code_card.dart";
import "package:ownsecret/app/widget/dock.dart";
import "package:ownsecret/app/widget/pieces.dart";
import "package:ownsecret/app/widget/reason.dart";
import "package:ownsecret/cipher/model/join_reached.dart";
import "package:ownsecret/signin/model/joining.dart";
import "package:ownsecret/signin/store/joining.dart";

class JoinWaitingContent extends StatelessWidget {
  const JoinWaitingContent({super.key});

  @override
  Widget build(BuildContext context) => PopScope(
    canPop: false,
    child: CardPage(
      title: "Waiting to be let in",
      dock: [
        PillButton(
          onPressed: () =>
              joinStepped(Caffeine.of(context), const JoinStep.gaveUp()),
          label: "Give up",
        ),
      ],
      children: [
        switch (context.state(joining)) {
          JoiningWaiting(:final reached) => _Waiting(reached: reached),
          JoiningIdle() || JoiningAsking() => const Working(),
        },
      ],
    ),
  );
}

class _Waiting extends StatelessWidget {
  const _Waiting({required this.reached});

  final JoinReached? reached;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      if (reached case final JoinReached said) ...[
        CodeCard(said.code),
        const Remark("Check that this code is the one the other device shows."),
      ] else
        const Remark(
          "Open the app on a device that already holds the account.",
        ),
    ],
  );
}
