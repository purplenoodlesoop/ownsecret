import "package:caffeine/caffeine.dart";
import "package:flutter/material.dart";
import "package:flutter_caffeine/flutter_caffeine.dart";
import "package:ownsecret/address/widget/server_field.dart";
import "package:ownsecret/app/widget/field.dart";
import "package:ownsecret/app/widget/reason.dart";
import "package:ownsecret/signin/model/entrance.dart";
import "package:ownsecret/signin/store/entrance.dart";
import "package:ownsecret/signup/model/sign_up.dart";
import "package:ownsecret/signup/store/sign_up.dart";
import "package:ownsecret/signup/widget/phrase_content.dart";

class SignUpContent extends StatelessWidget {
  const SignUpContent({super.key});

  @override
  Widget build(BuildContext context) {
    final held = context.state(signUp);
    final scope = Caffeine.of(context);
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) {
          held._backIn(scope);
        }
      },
      child: Scaffold(
        appBar: AppBar(title: Text(held._title)),
        body: switch (held) {
          SignUpAsking(:final email, :final server, :final error) => _Asking(
            email: email,
            server: server,
            error: error,
          ),
          SignUpReading(:final phrase) => PhraseShown(phrase: phrase),
          SignUpConfirming(:final words, :final error) => PhraseAsked(
            words: words,
            error: error,
          ),
          SignUpChecking() || SignUpCreating() => const Working(),
        },
      ),
    );
  }
}

extension on SignUp {
  void _backIn(Scope scope) {
    if (this is SignUpConfirming) {
      signUpWentBack(scope);
      return;
    }
    signUpReset(scope);
    entranceOpened(scope, const Entrance.signingIn());
  }

  String get _title => switch (this) {
    SignUpReading() => "Your recovery phrase",
    SignUpConfirming() => "The phrase, back",
    SignUpAsking() || SignUpChecking() || SignUpCreating() => "A new account",
  };
}

class _Asking extends StatelessWidget {
  const _Asking({required this.email, required this.server, this.error});

  final String email;
  final String server;
  final String? error;

  @override
  Widget build(BuildContext context) {
    final scope = Caffeine.of(context);
    return ListView(
      padding: const EdgeInsets.all(24),
      children: [
        ServerField(
          initial: server,
          onTyped: (text) => signUpServerTyped(scope, text),
        ),
        TypedField(
          label: "Email address",
          initial: email,
          hint: "name@example.org",
          onTyped: (text) => signUpEmailTyped(scope, text),
        ),
        if (error case final String said) Reason(said),
        const SizedBox(height: 8),
        FilledButton(
          onPressed: () => signUpSubmitted(scope),
          child: const Text("Continue"),
        ),
        TextButton(
          onPressed: () {
            signUpReset(scope);
            entranceOpened(scope, const Entrance.signingIn());
          },
          child: const Text("Back"),
        ),
      ],
    );
  }
}
