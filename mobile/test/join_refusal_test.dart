import "package:caffeine/caffeine.dart";
import "package:flutter_test/flutter_test.dart";
import "package:ownsecret/devices/model/approvals.dart";
import "package:ownsecret/devices/store/approvals.dart";
import "package:ownsecret/session/model/session.dart";
import "package:ownsecret/session/store/session.dart";
import "package:ownsecret/signin/model/entrance.dart";
import "package:ownsecret/signin/model/joining.dart";
import "package:ownsecret/signin/model/sign_in.dart";
import "package:ownsecret/signin/store/entrance.dart";
import "package:ownsecret/signin/store/joining.dart";
import "package:ownsecret/signin/store/sign_in.dart";

import "fake/harness.dart";
import "fake/join_steps.dart";
import "fake/steps.dart";

void main() {
  group("joining by an approval", () {
    test("refuses an address no account on the server has", () async {
      final harness = await Harness.start();
      await harness.device().scope.signUpWith("ann@example.org");
      final second = harness.device(name: "Second device", seed: 2).scope;
      signInServerTyped(second, Harness.server.text);
      signInEmailTyped(second, "bob@example.org");
      signInJoinAsked(second);
      final said = await second.until<SignInForm, SignInForm>(
        signInForm,
        where: (form) => form.error != null,
      );
      expect(said.error, contains("No account"));
      await harness.stop();
    });

    test("refuses a server address that is not an https URL", () async {
      final harness = await Harness.start();
      final device = harness.device().scope;
      signInServerTyped(device, "vault.example.org");
      signInEmailTyped(device, "ann@example.org");
      signInJoinAsked(device);
      final said = await device.until<SignInForm, SignInForm>(
        signInForm,
        where: (form) => form.error != null,
      );
      expect(said.error, contains("https"));
      await harness.stop();
    });

    test("comes back to the sign-in screen when it is refused", () async {
      final harness = await Harness.start();
      final first = harness.device(name: "First device").scope;
      await first.signUpWith("ann@example.org");
      final second = harness.device(name: "Second device", seed: 2).scope;
      await second.askToJoin("ann@example.org");
      final asked = await first.reaching();
      joinAnswered(first, JoinAnswer.refused(asked.waiting.single.request));
      final said = await second.until<SignInForm, SignInForm>(
        signInForm,
        where: (form) => form.error != null,
      );
      expect(said.error, contains("turned this one away"));
      expect(second.read(entrance), const Entrance.signingIn());
      expect(second.read(session), const Session.signedOut());
      await harness.stop();
    });

    test("comes back when the asking device gives up", () async {
      final harness = await Harness.start();
      final first = harness.device(name: "First device").scope;
      await first.signUpWith("ann@example.org");
      final second = harness.device(name: "Second device", seed: 2).scope;
      await second.askToJoin("ann@example.org");
      joinStepped(second, const JoinStep.gaveUp());
      final said = await second.until<SignInForm, SignInForm>(
        signInForm,
        where: (form) => form.error != null,
      );
      expect(said.error, contains("gave up"));
      expect(second.read(entrance), const Entrance.signingIn());
      expect(second.read(session), const Session.signedOut());
      await harness.stop();
    });

    test("comes back when nobody answers it in time", () async {
      final harness = await Harness.start();
      final first = harness.device(name: "First device").scope;
      await first.signUpWith("ann@example.org");
      final second = harness.device(name: "Second device", seed: 2).scope;
      await second.askToJoin("ann@example.org");
      await first.reaching();
      harness.world.expireJoins();
      final said = await second.until<SignInForm, SignInForm>(
        signInForm,
        where: (form) => form.error != null,
      );
      expect(said.error, contains("in time"));
      expect(second.read(session), const Session.signedOut());
      await harness.stop();
    });
  });
}
