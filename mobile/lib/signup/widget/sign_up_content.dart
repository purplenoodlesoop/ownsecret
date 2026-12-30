import "dart:async";

import "package:caffeine/caffeine.dart";
import "package:flutter/material.dart";
import "package:flutter_caffeine/flutter_caffeine.dart";
import "package:ownsecret/address/widget/server_field.dart";
import "package:ownsecret/app/widget/card_page.dart";
import "package:ownsecret/app/widget/confirm.dart";
import "package:ownsecret/app/widget/dock.dart";
import "package:ownsecret/app/widget/field.dart";
import "package:ownsecret/app/widget/reason.dart";
import "package:ownsecret/signin/model/entrance.dart";
import "package:ownsecret/signin/store/entrance.dart";
import "package:ownsecret/signup/model/setback.dart";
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
          held._backIn(context);
        }
      },
      child: CardPage(
        title: held._title,
        dock: held._dock(context),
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
          SignUpConfirming(:final words, :final setback) => [
            PhraseAsked(words: words, setback: setback),
          ],
          SignUpGoingOn(:final asked, :final setback) => [
            AccountAwaited(pair: asked.pair, setback: setback),
          ],
          SignUpChecking() || SignUpCreating() => const [Working()],
        },
      ),
    );
  }
}

extension on SignUp {
  void _backIn(BuildContext context) {
    final scope = Caffeine.of(context);
    switch (this) {
      case SignUpAsking() || SignUpChecking():
        signUpReset(scope);
        entranceOpened(scope, const Entrance.signingIn());
      case SignUpConfirming():
        signUpWentBack(scope);
      case SignUpReading() || SignUpGoingOn() || SignUpCreating(asked: _?):
        unawaited(_giveUpIn(context));
      case SignUpCreating():
        return;
    }
  }

  Future<void> _giveUpIn(BuildContext context) async {
    final scope = Caffeine.of(context);
    if (await Confirm.ask(
      context,
      title: "Begin again?",
      question: _lost,
      act: "Begin again",
    )) {
      signUpGivenUp(scope);
    }
  }

  String get _lost => wanted == null || metWith is SetbackLasting
      ? "The twelve words you were shown are lost: they belong to no account, "
            "and the next one comes with other words."
      : "The twelve words you wrote down are lost to this device, and the next "
            "account comes with other words. If the server has made this one "
            "already, its address stays taken, and only those words open it.";

  List<Widget> _dock(BuildContext context) => [
    RoundButton(
      onPressed: () => _backIn(context),
      icon: Icons.arrow_back_rounded,
      tooltip: "Back",
    ),
    if (_next case (final String label, final void Function(BuildContext) act))
      PillButton(
        onPressed: this is SignUpConfirming && !isAnswered
            ? null
            : () => act(context),
        label: label,
        weight: Weight.leading,
      ),
  ];

  (String, void Function(BuildContext))? get _next => switch (this) {
    SignUpAsking() => ("Continue", signUpSubmitted._in),
    SignUpReading() => ("I have written them down", signUpPhraseKept._in),
    SignUpConfirming(setback: SetbackLasting()) ||
    SignUpGoingOn(
      setback: SetbackLasting(),
    ) => ("Begin again", (context) => unawaited(_giveUpIn(context))),
    SignUpConfirming(setback: null || SetbackOtherWords()) => (
      "Make the account",
      signUpConfirmed._in,
    ),
    SignUpConfirming() ||
    SignUpGoingOn(setback: _?) => ("Try again", signUpConfirmed._in),
    SignUpChecking() || SignUpCreating() || SignUpGoingOn() => null,
  };

  String get _title => switch (this) {
    SignUpReading() => "Your recovery phrase",
    SignUpConfirming() => "The phrase, back",
    SignUpAsking() ||
    SignUpChecking() ||
    SignUpCreating() ||
    SignUpGoingOn() => "A new account",
  };
}

extension on Event<void> {
  void _in(BuildContext context) => this(Caffeine.of(context));
}
