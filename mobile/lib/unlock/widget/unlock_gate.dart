import "package:caffeine/caffeine.dart";
import "package:flutter/material.dart";
import "package:flutter_caffeine/flutter_caffeine.dart";
import "package:ownsecret/app/widget/card_page.dart";
import "package:ownsecret/app/widget/dock.dart";
import "package:ownsecret/app/widget/reason.dart";
import "package:ownsecret/session/store/session.dart";
import "package:ownsecret/unlock/model/gate.dart";
import "package:ownsecret/unlock/store/gate.dart";
import "package:ownsecret/unlock/store/unlock.dart";

class UnlockGate extends StatelessWidget {
  const UnlockGate({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final held = context.state(gate);
    return Stack(
      fit: StackFit.expand,
      children: [
        Visibility(
          visible: held == Gate.open,
          maintainState: true,
          child: child,
        ),
        switch (held) {
          Gate.waiting => const Scaffold(body: Working()),
          Gate.refused => const _Refused(),
          Gate.open => const SizedBox.shrink(),
        },
      ],
    );
  }
}

class _Refused extends StatelessWidget {
  const _Refused();

  @override
  Widget build(BuildContext context) => CardPage(
    title: "OwnSecret is locked.",
    dock: [
      if (context.state(deviceStore).forgettable)
        PillButton(
          onPressed: () => sessionForgotten(Caffeine.of(context)),
          label: "Forget this browser",
        ),
      PillButton(
        onPressed: () => unlockAsked(Caffeine.of(context)),
        label: "Try again",
        weight: Weight.leading,
      ),
    ],
    children: const [],
  );
}
