import "package:caffeine/caffeine.dart";
import "package:ownsecret/phrase/model/recovery_phrase.dart";
import "package:ownsecret/session/model/session.dart";
import "package:ownsecret/session/store/session.dart";
import "package:ownsecret/signin/store/recovery.dart";
import "package:ownsecret/signup/model/sign_up.dart";
import "package:ownsecret/signup/store/sign_up.dart";

import "harness.dart";
import "steps.dart";

extension Told on SignUp {
  String? get told => metWith?.said;
}

extension SigningUp on Scope {
  static const _ann = "ann@example.org";

  Future<RecoveryPhrase> wordsShown([String email = _ann]) async {
    signUpEmailTyped(this, email);
    signUpServerTyped(this, Harness.server.text);
    signUpSubmitted(this);
    return (await until<SignUp, SignUpReading>(signUp)).phrase;
  }

  Future<RecoveryPhrase> wordsGiven([String email = _ann]) async {
    final phrase = await wordsShown(email);
    signUpPhraseKept(this);
    await giveTheWordsBack(phrase);
    return phrase;
  }

  Future<SignUpConfirming> setBack(RecoveryPhrase phrase) =>
      until<SignUp, SignUpConfirming>(
        signUp,
        where: (held) => held.phrase == phrase && held.told != null,
      );

  Future<SessionSignedIn> signedIn() =>
      until<Session, SessionSignedIn>(session);

  Future<void> broughtBackBy(RecoveryPhrase phrase) async {
    recoveryServerTyped(this, Harness.server.text);
    recoveryWordsTyped(this, phrase.text);
    recoverySubmitted(this);
    await signedIn();
  }
}
