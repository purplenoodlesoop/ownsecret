import "package:caffeine/caffeine.dart";
import "package:flutter_test/flutter_test.dart";
import "package:ownsecret/unlock/model/unlock.dart";
import "package:ownsecret/unlock/store/unlock.dart";

import "fake/credential.dart";
import "fake/foregrounds.dart";
import "support_units_unlock.dart";

void main() {
  group("locking by hand", () {
    test(
      "stands where a cold launch stands until the credential is given",
      () async {
        final credential = AskedCredential();
        final scope = credential.scopeOn(TestForegrounds());
        expect(scope.read(unlock), const Unlock.locked());
        await pumpEventQueue();
        credential.answer(given: true);
        await pumpEventQueue();
        expect(scope.read(unlock), const Unlock.opened());

        lockAsked(scope);
        await pumpEventQueue();
        expect(scope.read(unlock), const Unlock.locked());
        expect(credential.waiting, 1);

        credential.answer(given: true);
        await pumpEventQueue();
        expect(scope.read(unlock), const Unlock.opened());
        scope.dispose();
      },
    );

    test("shows nothing when the credential is refused", () async {
      final credential = CountingCredential.inTurn(
        has: true,
        answers: [true, false],
      );
      final scope = credential.scopeOn(TestForegrounds());
      expect(scope.read(unlock), const Unlock.locked());
      await pumpEventQueue();
      lockAsked(scope);
      await pumpEventQueue();
      expect(credential.asked, 2);
      expect(scope.read(unlock), const Unlock.refused());
      scope.dispose();
    });

    test(
      "opens straight back where the platform offers no credential",
      () async {
        final credential = CountingCredential(has: false, answer: true);
        final scope = credential.scopeOn(TestForegrounds());
        expect(scope.read(unlock), const Unlock.locked());
        await pumpEventQueue();
        lockAsked(scope);
        await pumpEventQueue();
        expect(credential.asked, 0);
        expect(scope.read(unlock), const Unlock.opened());
        scope.dispose();
      },
    );

    test("asks nothing more while the app is already locked", () async {
      final credential = AskedCredential();
      final scope = credential.scopeOn(TestForegrounds());
      expect(scope.read(unlock), const Unlock.locked());
      await pumpEventQueue();
      lockAsked(scope);
      await pumpEventQueue();
      expect(scope.read(unlock), const Unlock.locked());
      expect(credential.waiting, 1);
      scope.dispose();
    });
  });

  group("coming back to the app", () {
    test("asks nothing when it was away less than a minute", () async {
      final credential = CountingCredential(has: true, answer: true);
      final screen = TestForegrounds();
      final scope = credential.scopeOn(screen);
      expect(scope.read(unlock), const Unlock.locked());
      await pumpEventQueue();
      screen.resume(away: Unlock.absence - const Duration(seconds: 1));
      await pumpEventQueue();
      expect(credential.asked, 1);
      expect(scope.read(unlock), const Unlock.opened());
      scope.dispose();
    });

    test("asks again once it has been away a minute", () async {
      final credential = CountingCredential(has: true, answer: true);
      final screen = TestForegrounds();
      final scope = credential.scopeOn(screen);
      expect(scope.read(unlock), const Unlock.locked());
      await pumpEventQueue();
      screen.resume(away: Unlock.absence);
      await pumpEventQueue();
      expect(credential.asked, 2);
      expect(scope.read(unlock), const Unlock.opened());
      scope.dispose();
    });

    test("shows nothing again when the credential is refused", () async {
      final credential = CountingCredential.inTurn(
        has: true,
        answers: [true, false],
      );
      final screen = TestForegrounds();
      final scope = credential.scopeOn(screen);
      expect(scope.read(unlock), const Unlock.locked());
      await pumpEventQueue();
      expect(scope.read(unlock), const Unlock.opened());
      screen.resume(away: Unlock.absence);
      await pumpEventQueue();
      expect(credential.asked, 2);
      expect(scope.read(unlock), const Unlock.refused());
      scope.dispose();
    });

    test("asks nothing where the platform offers no credential", () async {
      final credential = CountingCredential(has: false, answer: true);
      final screen = TestForegrounds();
      final scope = credential.scopeOn(screen);
      expect(scope.read(unlock), const Unlock.locked());
      await pumpEventQueue();
      screen.resume(away: Unlock.absence * 10);
      await pumpEventQueue();
      expect(credential.asked, 0);
      expect(scope.read(unlock), const Unlock.opened());
      scope.dispose();
    });
  });
}
