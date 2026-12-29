import "package:caffeine/caffeine.dart";
import "package:flutter/material.dart";
import "package:flutter_caffeine/flutter_caffeine.dart";
import "package:ownsecret/app/widget/reason.dart";
import "package:ownsecret/cipher/model/join_reached.dart";
import "package:ownsecret/signin/model/joining.dart";
import "package:ownsecret/signin/store/joining.dart";

class JoinWaitingContent extends StatelessWidget {
  const JoinWaitingContent({super.key});

  @override
  Widget build(BuildContext context) => PopScope(
    canPop: false,
    child: Scaffold(
      appBar: AppBar(title: const Text("Waiting to be let in")),
      body: Center(
        child: switch (context.state(joining)) {
          JoiningWaiting(:final reached) => _Waiting(reached: reached),
          JoiningIdle() || JoiningAsking() => const Working(),
        },
      ),
    ),
  );
}

class _Waiting extends StatelessWidget {
  const _Waiting({required this.reached});

  final JoinReached? reached;

  @override
  Widget build(BuildContext context) => Column(
    mainAxisSize: MainAxisSize.min,
    children: [
      if (reached case final JoinReached said) ...[
        const Text("Check that this code is the one the other device shows."),
        const SizedBox(height: 16),
        Text(said.code, style: Theme.of(context).textTheme.displaySmall),
      ] else
        const Text("Open the app on a device that already holds the account."),
      const SizedBox(height: 24),
      TextButton(
        onPressed: () =>
            joinStepped(Caffeine.of(context), const JoinStep.gaveUp()),
        child: const Text("Give up"),
      ),
    ],
  );
}
