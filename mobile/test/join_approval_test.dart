import "package:caffeine/caffeine.dart";
import "package:flutter_test/flutter_test.dart";
import "package:ownsecret/devices/model/approvals.dart";
import "package:ownsecret/devices/store/approvals.dart";
import "package:ownsecret/session/model/session.dart";
import "package:ownsecret/session/store/session.dart";
import "package:ownsecret/signin/model/entrance.dart";
import "package:ownsecret/signin/model/sign_in.dart";
import "package:ownsecret/signin/store/entrance.dart";
import "package:ownsecret/signin/store/sign_in.dart";

import "fake/harness.dart";
import "fake/held.dart";
import "fake/holder_steps.dart";
import "fake/join_steps.dart";
import "fake/steps.dart";

void main() {
  group("joining by an approval", () {
    test("shows a code the approving device shows too", () async {
      final harness = await Harness.start();
      final first = harness.device(name: "First device").scope;
      await first.signUpWith("ann@example.org");
      final second = harness.device(name: "Second device", seed: 2).scope;
      await second.askToJoin("ann@example.org");
      expect(second.read(entrance), const Entrance.joining());
      final asked = await first.reaching();
      final reached = await second.reachedOn();
      expect(reached.code.length, 6);
      expect(asked.waiting.single.code, reached.code);
      expect(asked.waiting.single.request.device.name, "Second device");
      expect(second.read(session), const Session.signedOut());
      await harness.stop();
    });

    test("shows no code until a signed-in device takes it up", () async {
      final harness = await Harness.start();
      await harness.anAccountNoDeviceOf("ann@example.org");
      final second = harness.device(name: "Second device", seed: 2).scope;
      final waiting = await second.askToJoin("ann@example.org");
      expect(waiting.reached, isNull);
      await harness.stop();
    });

    test("shows every device of the account the same code", () async {
      final harness = await Harness.start();
      final (first, second, _) = await harness.twoDevices();
      final third = harness.device(name: "Third device", seed: 3).scope;
      await third.askToJoin("ann@example.org");
      final one = await first.scope.reaching();
      final other = await second.scope.reaching();
      final reached = await third.reachedOn();
      expect(one.waiting.single.code, reached.code);
      expect(other.waiting.single.code, reached.code);
      await harness.stop();
    });

    test("shows other digits when a server stands between the two", () async {
      final harness = await Harness.start();
      final first = harness.device(name: "First device").scope;
      await first.signUpWith("ann@example.org");
      harness.world.standing.value = await Standing.between();
      final second = harness.device(name: "Second device", seed: 2).scope;
      await second.askToJoin("ann@example.org");
      final asked = await first.reaching();
      final reached = await second.reachedOn();
      expect(asked.waiting.single.code, isNot(reached.code));
      await harness.stop();
    });

    test("takes no key material from a server standing between", () async {
      final harness = await Harness.start();
      final first = harness.device(name: "First device").scope;
      await first.signUpWith("ann@example.org");
      harness.world.standing.value = await Standing.between();
      final second = harness.device(name: "Second device", seed: 2).scope;
      await second.askToJoin("ann@example.org");
      final asked = await first.reaching();
      joinAnswered(first, JoinAnswer.approved(asked.waiting.single.request));
      final said = await second.until<SignInForm, SignInForm>(
        signInForm,
        where: (form) => form.error != null,
      );
      expect(said.error, isNotEmpty);
      expect(second.read(session), const Session.signedOut());
      await harness.stop();
    });

    test("takes no key material a server minted", () async {
      final harness = await Harness.start();
      final first = harness.device(name: "First device").scope;
      await first.signUpWith("ann@example.org");
      final second = harness.device(name: "Second device", seed: 2).scope;
      await second.askToJoin("ann@example.org");
      final asked = await first.reaching();
      harness.world.insteadOfSealedMaterial.value = await asked
          .mintedElsewhere();
      joinAnswered(first, JoinAnswer.approved(asked.waiting.single.request));
      final said = await second.until<SignInForm, SignInForm>(
        signInForm,
        where: (form) => form.error != null,
      );
      expect(said.error, isNotEmpty);
      expect(second.read(session), const Session.signedOut());
      await harness.stop();
    });

    test("lets the device in with the account's entries readable", () async {
      final harness = await Harness.start();
      final first = harness.device(name: "First device").scope;
      await first.signUpWith("ann@example.org");
      final held = await first.until<Session, SessionSignedIn>(session);
      final second = harness.device(name: "Second device", seed: 2).scope;
      await second.askToJoin("ann@example.org");
      final asked = await first.reaching();
      joinAnswered(first, JoinAnswer.approved(asked.waiting.single.request));
      final admitted = await second.until<Session, SessionSignedIn>(session);
      expect(admitted.material, held.material);
      expect(admitted.device.sealingKey, isNot(held.device.sealingKey));
      await harness.stop();
    });
  });
}
