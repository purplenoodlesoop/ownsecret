import "package:caffeine/caffeine.dart";
import "package:flutter/material.dart";
import "package:flutter_caffeine/flutter_caffeine.dart";
import "package:ownsecret/app/widget/field.dart";
import "package:ownsecret/app/widget/reason.dart";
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
    return Scaffold(
      appBar: AppBar(
        title: const Text("Protect this account anew"),
        automaticallyImplyLeading: false,
      ),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          const Text(
            "OwnSecret now seals keys so that a quantum computer cannot open "
            "them either. Only this account's twelve words can move it to "
            "such keys. They are used for this once and not kept. Your other "
            "devices, shares and links go on.",
          ),
          const SizedBox(height: 16),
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
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              TextButton(
                onPressed: held is RenewalAsking
                    ? () => renewalPutAside(scope)
                    : null,
                child: const Text("Not now"),
              ),
              const SizedBox(width: 8),
              FilledButton(
                onPressed: held is RenewalAsking
                    ? () => renewalGiven(scope)
                    : null,
                child: const Text("Give"),
              ),
            ],
          ),
        ],
      ),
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
        TypedField(
          label: "The twelve words",
          initial: words,
          onTyped: (text) => renewalWordsTyped(scope, text),
        ),
        if (error case final String said) Reason(said),
      ],
    );
  }
}
