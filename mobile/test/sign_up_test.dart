import "package:caffeine/caffeine.dart";
import "package:flutter_test/flutter_test.dart";
import "package:ownsecret/session/model/session.dart";
import "package:ownsecret/session/store/session.dart";
import "package:ownsecret/signin/model/recovery.dart";
import "package:ownsecret/signin/store/recovery.dart";
import "package:ownsecret/signup/model/setback.dart";
import "package:ownsecret/signup/model/sign_up.dart";
import "package:ownsecret/signup/store/sign_up.dart";

import "fake/harness.dart";
import "fake/steps.dart";

void main() {
  group("signing up", () {
    test("makes the account only once the words come back", () async {
      final harness = await Harness.start();
      final device = harness.device().scope;
      signUpEmailTyped(device, "ann@example.org");
      signUpServerTyped(device, Harness.server.text);
      signUpSubmitted(device);
      final shown = await device.until<SignUp, SignUpReading>(signUp);
      signUpPhraseKept(device);
      final asked = await device.until<SignUp, SignUpConfirming>(signUp);
      expect(asked.words.length, 4);
      expect(harness.world.accounts, isEmpty);
      expect(device.read(session), const Session.signedOut());
      await device.giveTheWordsBack(shown.phrase);
      await device.until<Session, SessionSignedIn>(session);
      expect(harness.world.accounts.keys, ["ann@example.org"]);
      await harness.stop();
    });

    test(
      "refuses words that are not the phrase's, and makes nothing",
      () async {
        final harness = await Harness.start();
        final device = harness.device().scope;
        signUpEmailTyped(device, "ann@example.org");
        signUpServerTyped(device, Harness.server.text);
        signUpSubmitted(device);
        final shown = await device.until<SignUp, SignUpReading>(signUp);
        signUpPhraseKept(device);
        final asked = await device.until<SignUp, SignUpConfirming>(signUp);
        for (final word in asked.words) {
          signUpWordTyped(
            device,
            AskedWord(position: word.position, typed: "notaword"),
          );
        }
        signUpConfirmed(device);
        final refused = await device.until<SignUp, SignUpConfirming>(
          signUp,
          where: (held) => held.setback != null,
        );
        expect(refused.setback, const Setback.otherWords());
        expect(harness.world.accounts, isEmpty);
        expect(device.read(session), const Session.signedOut());
        expect(shown.phrase.words.length, 12);
        await harness.stop();
      },
    );

    test("shows the phrase again on the way back, words cleared", () async {
      final harness = await Harness.start();
      final device = harness.device().scope;
      signUpEmailTyped(device, "ann@example.org");
      signUpServerTyped(device, Harness.server.text);
      signUpSubmitted(device);
      final shown = await device.until<SignUp, SignUpReading>(signUp);
      signUpPhraseKept(device);
      final asked = await device.until<SignUp, SignUpConfirming>(signUp);
      signUpWordTyped(
        device,
        AskedWord(position: asked.words.first.position, typed: "typed"),
      );
      signUpWentBack(device);
      final again = await device.until<SignUp, SignUpReading>(signUp);
      expect(again.phrase, shown.phrase);
      signUpPhraseKept(device);
      final afresh = await device.until<SignUp, SignUpConfirming>(signUp);
      expect(afresh.words.every((word) => word.typed.isEmpty), isTrue);
      await harness.stop();
    });

    test(
      "is left with the address free and a phrase nothing signs in",
      () async {
        final harness = await Harness.start();
        final left = harness.device().scope;
        signUpEmailTyped(left, "ann@example.org");
        signUpServerTyped(left, Harness.server.text);
        signUpSubmitted(left);
        final abandoned = await left.until<SignUp, SignUpReading>(signUp);
        signUpPhraseKept(left);
        await left.until<SignUp, SignUpConfirming>(signUp);
        final afresh = harness.device(name: "The app again", seed: 2).scope;
        final phrase = await afresh.signUpWith("ann@example.org");
        expect(phrase, isNot(abandoned.phrase));
        expect(harness.world.accounts.keys, ["ann@example.org"]);
        final elsewhere = harness.device(name: "Elsewhere", seed: 3).scope;
        recoveryServerTyped(elsewhere, Harness.server.text);
        recoveryWordsTyped(elsewhere, abandoned.phrase.text);
        recoverySubmitted(elsewhere);
        final said = await elsewhere.until<Recovery, RecoveryTyping>(
          recovery,
          where: (held) => held.error != null,
        );
        expect(said.error, isNotNull);
        expect(elsewhere.read(session), const Session.signedOut());
        await harness.stop();
      },
    );

    test("keeps no phrase once the account is made", () async {
      final harness = await Harness.start();
      final device = harness.device().scope;
      await device.signUpWith("ann@example.org");
      expect(device.read(signUp), const SignUp.asking());
      await harness.stop();
    });
  });
}
