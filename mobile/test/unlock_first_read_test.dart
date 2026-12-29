import "package:caffeine/caffeine.dart";
import "package:flutter_test/flutter_test.dart";
import "package:ownsecret/unlock/model/unlock.dart";
import "package:ownsecret/unlock/store/answered.dart";
import "package:ownsecret/unlock/store/unlock.dart";

import "fake/enforcement.dart";
import "fake/foregrounds.dart";
import "support_units_unlock.dart";

void main() {
  group("where the store asks only before it first answers", () {
    test("a cold launch adds no asking of the app's own", () async {
      final credential = CountingCredential(has: true, answer: true);
      final scope = credential.scopeOn(
        TestForegrounds(),
        asks: StoreAsking.firstRead,
      );
      expect(scope.read(unlock), const Unlock.locked());
      await pumpEventQueue();
      expect(scope.read(unlock), const Unlock.opened());
      expect(credential.asked, 0);
      scope.dispose();
    });

    test("locking once it has answered asks the app's own", () async {
      final credential = CountingCredential(has: true, answer: true);
      final scope = credential.scopeOn(
        TestForegrounds(),
        asks: StoreAsking.firstRead,
      );
      expect(scope.read(unlock), const Unlock.locked());
      await pumpEventQueue();
      storeAnswered(scope);
      lockAsked(scope);
      await pumpEventQueue();
      expect(credential.asked, 1);
      expect(scope.read(unlock), const Unlock.opened());
      scope.dispose();
    });

    test("a minute away once it has answered asks the app's own", () async {
      final credential = CountingCredential(has: true, answer: true);
      final screen = TestForegrounds();
      final scope = credential.scopeOn(screen, asks: StoreAsking.firstRead);
      expect(scope.read(unlock), const Unlock.locked());
      await pumpEventQueue();
      storeAnswered(scope);
      screen.resume(away: Unlock.absence);
      await pumpEventQueue();
      expect(credential.asked, 1);
      expect(scope.read(unlock), const Unlock.opened());
      scope.dispose();
    });

    test("trying again after a refusal asks the app's own again", () async {
      final credential = CountingCredential.inTurn(
        has: true,
        answers: [false, true],
      );
      final scope = credential.scopeOn(
        TestForegrounds(),
        asks: StoreAsking.firstRead,
      );
      expect(scope.read(unlock), const Unlock.locked());
      await pumpEventQueue();
      storeAnswered(scope);
      lockAsked(scope);
      await pumpEventQueue();
      expect(scope.read(unlock), const Unlock.refused());

      unlockAsked(scope);
      await pumpEventQueue();
      expect(credential.asked, 2);
      expect(scope.read(unlock), const Unlock.opened());
      scope.dispose();
    });
  });
}
