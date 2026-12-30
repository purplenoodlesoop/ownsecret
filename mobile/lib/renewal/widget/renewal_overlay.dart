import "package:caffeine/caffeine.dart";
import "package:fast_immutable_collections/fast_immutable_collections.dart";
import "package:flutter/material.dart";
import "package:flutter_caffeine/flutter_caffeine.dart";
import "package:ownsecret/app/widget/card_page.dart";
import "package:ownsecret/app/widget/dock.dart";
import "package:ownsecret/app/widget/pieces.dart";
import "package:ownsecret/app/widget/reason.dart";
import "package:ownsecret/phrase/widget/words_field.dart";
import "package:ownsecret/renewal/model/renewal_ask.dart";
import "package:ownsecret/renewal/store/renewal_ask.dart";

class RenewalOverlay extends StatelessWidget {
  const RenewalOverlay({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) => Stack(
    children: [
      child,
      if (context.state(renewalAsk).shown)
        Positioned.fill(
          child: Overlay(
            initialEntries: [OverlayEntry(builder: (_) => const _Asking())],
          ),
        ),
    ],
  );
}

class _Asking extends StatelessWidget {
  const _Asking();

  @override
  Widget build(BuildContext context) {
    final scope = Caffeine.of(context);
    final held = context.state(renewalAsk);
    return CardPage(
      title: "Protect this account anew",
      dock: [
        PillButton(
          onPressed: held is RenewalAsking
              ? () => renewalPutAside(scope)
              : null,
          label: "Not now",
        ),
        PillButton(
          onPressed: held.isReady ? () => renewalGiven(scope) : null,
          label: "Give",
          weight: Weight.leading,
        ),
      ],
      children: [
        const Remark(
          "OwnSecret now seals keys so that a quantum computer cannot open "
          "them either. Only this account's twelve words can move it to "
          "such keys. They are used for this once and not kept. Your other "
          "devices, shares and links go on.",
        ),
        switch (held) {
          RenewalAsking(:final words, :final error) => _Words(
            words: words,
            error: error,
          ),
          RenewalIdle() ||
          RenewalDue() ||
          RenewalGiving() ||
          RenewalPutAside() ||
          RenewalHeld() => const Working(),
        },
      ],
    );
  }
}

class _Words extends StatelessWidget {
  const _Words({required this.words, required this.error});

  final String words;

  final String? error;

  @override
  Widget build(BuildContext context) {
    final scope = Caffeine.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        WordsField(
          initial: words.split(" ").lock,
          isFirst: false,
          onGiven: (given) => renewalWordsTyped(scope, given.join(" ")),
          outcome: switch (error) {
            null => null,
            final String said => Reason(said),
          },
        ),
      ],
    );
  }
}
