import "package:caffeine/caffeine.dart";
import "package:flutter_test/flutter_test.dart";
import "package:ownsecret/session/model/session.dart";
import "package:ownsecret/session/store/session.dart";
import "package:ownsecret/signup/model/sign_up.dart";
import "package:ownsecret/signup/store/sign_up.dart";

import "fake/harness.dart";
import "fake/steps.dart";

void main() {
  group("signing up", () {
    test("refuses an address the server holds, before any phrase", () async {
      final harness = await Harness.start();
      await harness.device().scope.signUpWith("ann@example.org");
      final second = harness.device(name: "Another device", seed: 2).scope;
      signUpEmailTyped(second, "Ann@Example.org");
      signUpServerTyped(second, Harness.server.text);
      signUpSubmitted(second);
      final refused = await second.until<SignUp, SignUpAsking>(
        signUp,
        where: (held) => held.error != null,
      );
      expect(refused.error, contains("does not take that address"));
      expect(second.read(session), const Session.signedOut());
      await harness.stop();
    });

    test("refuses text that is not shaped like an address", () async {
      final harness = await Harness.start();
      final device = harness.device().scope;
      signUpEmailTyped(device, "ann");
      signUpServerTyped(device, Harness.server.text);
      signUpSubmitted(device);
      final refused = await device.until<SignUp, SignUpAsking>(
        signUp,
        where: (held) => held.error != null,
      );
      expect(refused.error, contains("name@example.org"));
      await harness.stop();
    });

    test("refuses a server address that is not an https URL", () async {
      final harness = await Harness.start();
      final device = harness.device().scope;
      signUpEmailTyped(device, "ann@example.org");
      signUpServerTyped(device, "vault.example.org");
      signUpSubmitted(device);
      final refused = await device.until<SignUp, SignUpAsking>(
        signUp,
        where: (held) => held.error != null,
      );
      expect(refused.error, contains("https"));
      await harness.stop();
    });

    test("refuses an unlisted address where the server keeps a list", () async {
      final harness = await Harness.start(permitted: ["ann@example.org"]);
      final refused = harness.device().scope;
      signUpEmailTyped(refused, "bob@example.org");
      signUpServerTyped(refused, Harness.server.text);
      signUpSubmitted(refused);
      final said = await refused.until<SignUp, SignUpAsking>(
        signUp,
        where: (held) => held.error != null,
      );
      expect(said.error, contains("does not let that address"));
      await harness
          .device(name: "Listed", seed: 2)
          .scope
          .signUpWith("ann@example.org");
      expect(harness.world.accounts.keys, ["ann@example.org"]);
      await harness.stop();
    });

    test("says so when the address is taken while it is under way", () async {
      final harness = await Harness.start();
      final device = harness.device().scope;
      signUpEmailTyped(device, "ann@example.org");
      signUpServerTyped(device, Harness.server.text);
      signUpSubmitted(device);
      final shown = await device.until<SignUp, SignUpReading>(signUp);
      signUpPhraseKept(device);
      await harness
          .device(name: "Quicker", seed: 2)
          .scope
          .signUpWith("ann@example.org");
      await device.giveTheWordsBack(shown.phrase);
      final refused = await device.until<SignUp, SignUpAsking>(
        signUp,
        where: (held) => held.error != null,
      );
      expect(refused.error, contains("does not take that address"));
      expect(device.read(session), const Session.signedOut());
      await harness.stop();
    });
  });
}
