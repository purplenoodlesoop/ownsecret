import "package:caffeine/caffeine.dart";
import "package:flutter/material.dart";
import "package:flutter_caffeine/flutter_caffeine.dart";
import "package:ownsecret/address/widget/server_field.dart";
import "package:ownsecret/app/widget/card_page.dart";
import "package:ownsecret/app/widget/dock.dart";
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
      child: CardPage(
        title: held._title,
        dock: held._dock(scope),
        children: switch (held) {
          SignUpAsking(:final email, :final server, :final error) => [
            ServerField(
              initial: server,
              onTyped: (text) => signUpServerTyped(scope, text),
            ),
            TypedField(
              label: "Email address",
              initial: email,
              hint: "name@example.org",
              keyboard: TextInputType.emailAddress,
              onTyped: (text) => signUpEmailTyped(scope, text),
            ),
            if (error case final String said) Reason(said),
          ],
          SignUpReading(:final phrase) => [PhraseShown(phrase: phrase)],
          SignUpConfirming(:final words, :final error) => [
            PhraseAsked(words: words, error: error),
          ],
          SignUpChecking() || SignUpCreating() => const [Working()],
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

  List<Widget> _dock(Scope scope) => [
    RoundButton(
      onPressed: () => _backIn(scope),
      icon: Icons.arrow_back_rounded,
      tooltip: "Back",
    ),
    if (_next case (final String label, final Event<void> act))
      PillButton(
        onPressed: this is SignUpConfirming && !isAnswered
            ? null
            : () => act(scope),
        label: label,
        weight: Weight.leading,
      ),
  ];

  (String, Event<void>)? get _next => switch (this) {
    SignUpAsking() => ("Continue", signUpSubmitted),
    SignUpReading() => ("I have written them down", signUpPhraseKept),
    SignUpConfirming() => ("Make the account", signUpConfirmed),
    SignUpChecking() || SignUpCreating() => null,
  };

  String get _title => switch (this) {
    SignUpReading() => "Your recovery phrase",
    SignUpConfirming() => "The phrase, back",
    SignUpAsking() || SignUpChecking() || SignUpCreating() => "A new account",
  };
}
