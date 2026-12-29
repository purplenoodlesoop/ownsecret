import "package:caffeine/caffeine.dart";
import "package:flutter/material.dart";
import "package:flutter_caffeine/flutter_caffeine.dart";
import "package:ownsecret/address/widget/server_field.dart";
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
      child: Scaffold(
        appBar: AppBar(title: const Text("Recovery phrase")),
        body: switch (context.state(recovery)) {
          RecoveryTyping(:final server, :final words, :final error) => _Typing(
            server: server,
            words: words,
            error: error,
          ),
          RecoveryWorking() => const Working(),
        },
      ),
    );
  }
}

class _Typing extends StatelessWidget {
  const _Typing({required this.server, required this.words, this.error});

  final String server;
  final String words;
  final String? error;

  @override
  Widget build(BuildContext context) {
    final scope = Caffeine.of(context);
    return ListView(
      padding: const EdgeInsets.all(24),
      children: [
        ServerField(
          initial: server,
          onTyped: (text) => recoveryServerTyped(scope, text),
        ),
        TypedField(
          label: "The twelve words",
          initial: words,
          onTyped: (text) => recoveryWordsTyped(scope, text),
        ),
        if (error case final String said) Reason(said),
        const SizedBox(height: 8),
        FilledButton(
          onPressed: () => recoverySubmitted(scope),
          child: const Text("Bring the account back"),
        ),
        TextButton(
          onPressed: () => entranceOpened(scope, const Entrance.signingIn()),
          child: const Text("Back"),
        ),
      ],
    );
  }
}
