import "package:caffeine/caffeine.dart";
import "package:flutter_test/flutter_test.dart";
import "package:ownsecret/session/model/passkeys.dart";
import "package:ownsecret/session/model/readiness.dart";
import "package:ownsecret/session/model/session.dart";
import "package:ownsecret/session/store/session.dart";
import "package:ownsecret/signin/model/recovery.dart";
import "package:ownsecret/signin/model/sign_in.dart";
import "package:ownsecret/signin/store/recovery.dart";
import "package:ownsecret/signin/store/sign_in.dart";
import "package:ownsecret/signup/model/sign_up.dart";
import "package:ownsecret/signup/store/sign_up.dart";

import "fake/device_store.dart";
import "fake/harness.dart";
import "fake/steps.dart";

void main() {
  final noPasskey = MemoryDeviceStore(
    readiness: Readiness.refused(PasskeyRefusal.none.reason),
  );

  group("a browser that offers no passkey", () {
    test("cannot sign up, and says why before any phrase", () async {
      final harness = await Harness.start();
      final browser = harness.device(store: noPasskey).scope;
      signUpEmailTyped(browser, "ann@example.org");
      signUpServerTyped(browser, Harness.server.text);
      signUpSubmitted(browser);
      final refused = await browser.until<SignUp, SignUpAsking>(
        signUp,
        where: (held) => held.error != null,
      );
      expect(refused.error, PasskeyRefusal.none.reason);
      expect(harness.world.accounts, isEmpty);
      await harness.stop();
    });

    test("cannot join, and says why on the sign-in screen", () async {
      final harness = await Harness.start();
      await harness.device().scope.signUpWith("ann@example.org");
      final browser = harness.device(store: noPasskey, seed: 2).scope;
      signInServerTyped(browser, Harness.server.text);
      signInEmailTyped(browser, "ann@example.org");
      signInJoinAsked(browser);
      final said = await browser.until<SignInForm, SignInForm>(
        signInForm,
        where: (form) => form.error != null,
      );
      expect(said.error, PasskeyRefusal.none.reason);
      expect(browser.read(session), const Session.signedOut());
      await harness.stop();
    });

    test("cannot recover, and says why", () async {
      final harness = await Harness.start();
      final phrase = await harness.device().scope.signUpWith("ann@example.org");
      final browser = harness.device(store: noPasskey, seed: 3).scope;
      recoveryServerTyped(browser, Harness.server.text);
      recoveryWordsTyped(browser, phrase.text);
      recoverySubmitted(browser);
      final said = await browser.until<Recovery, RecoveryTyping>(
        recovery,
        where: (held) => held.error != null,
      );
      expect(said.error, PasskeyRefusal.none.reason);
      expect(browser.read(session), const Session.signedOut());
      await harness.stop();
    });
  });
}
