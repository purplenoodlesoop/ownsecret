import "package:caffeine/caffeine.dart";
import "package:flutter/material.dart";
import "package:flutter_caffeine/flutter_caffeine.dart";
import "package:ownsecret/address/widget/server_field.dart";
import "package:ownsecret/app/widget/card_page.dart";
import "package:ownsecret/app/widget/dock.dart";
import "package:ownsecret/app/widget/field.dart";
import "package:ownsecret/app/widget/reason.dart";
import "package:ownsecret/signin/model/entrance.dart";
import "package:ownsecret/signin/model/recovery.dart";
import "package:ownsecret/signin/store/entrance.dart";
import "package:ownsecret/signin/store/recovery.dart";

class RecoverContent extends StatelessWidget {
  const RecoverContent({super.key});

  @override
  Widget build(BuildContext context) {
    final scope = Caffeine.of(context);
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) {
          entranceOpened(scope, const Entrance.signingIn());
        }
      },
      child: CardPage(
        title: "Your twelve words",
        dock: [
          RoundButton(
            onPressed: () => entranceOpened(scope, const Entrance.signingIn()),
            icon: Icons.arrow_back_rounded,
            tooltip: "Back",
          ),
          PillButton(
            onPressed: context.state(recovery) is RecoveryTyping
                ? () => recoverySubmitted(scope)
                : null,
            label: "Bring the account back",
            weight: Weight.leading,
          ),
        ],
        children: switch (context.state(recovery)) {
          RecoveryTyping(:final server, :final words, :final error) => [
            ServerField(
              initial: server,
              onTyped: (text) => recoveryServerTyped(scope, text),
            ),
            TypedField(
              label: "The twelve words",
              initial: words,
              isLong: true,
              onTyped: (text) => recoveryWordsTyped(scope, text),
            ),
            if (error case final String said) Reason(said),
          ],
          RecoveryWorking() => const [Working()],
        },
      ),
    );
  }
}
