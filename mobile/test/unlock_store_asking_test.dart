import "dart:async";

import "package:caffeine/caffeine.dart";
import "package:flutter_test/flutter_test.dart";
import "package:ownsecret/app/foregrounds.dart";
import "package:ownsecret/app/store/foregrounds.dart";
import "package:ownsecret/session/model/store_enforcement.dart";
import "package:ownsecret/session/store/enforcement.dart";
import "package:ownsecret/unlock/model/frames.dart";
import "package:ownsecret/unlock/model/platform_credential.dart";
import "package:ownsecret/unlock/model/unlock.dart";
import "package:ownsecret/unlock/store/answered.dart";
import "package:ownsecret/unlock/store/credential.dart";
import "package:ownsecret/unlock/store/frames.dart";
import "package:ownsecret/unlock/store/unlock.dart";

import "fake/enforcement.dart";
import "fake/foregrounds.dart";
import "support_units_unlock.dart";

void main() {
  group("where the store asks on every read", () {
    test("a cold launch adds no asking of the app's own", () async {
      final credential = CountingCredential(has: true, answer: true);
      final scope = credential.scopeOn(
        TestForegrounds(),
        asks: StoreAsking.everyRead,
      );
      expect(scope.read(unlock), const Unlock.locked());
      await pumpEventQueue();
      expect(scope.read(unlock), const Unlock.opened());
      expect(credential.asked, 0);
      scope.dispose();
    });

    test("locking leaves the asking to the store's next read", () async {
      final credential = CountingCredential(has: true, answer: true);
      final scope = credential.scopeOn(
        TestForegrounds(),
        asks: StoreAsking.everyRead,
      );
      expect(scope.read(unlock), const Unlock.locked());
      await pumpEventQueue();
      storeAnswered(scope);
      final seen = <Unlock>[];
      final states = scope.stream(unlock).listen(seen.add);
      lockAsked(scope);
      await pumpEventQueue();
      expect(seen, [const Unlock.locked(), const Unlock.opened()]);
      expect(credential.asked, 0);
      await states.cancel();
      scope.dispose();
    });

    test("the store's own refusal is what leaves the app locked", () async {
      final credential = CountingCredential(has: true, answer: true);
      final scope = credential.scopeOn(
        TestForegrounds(),
        asks: StoreAsking.everyRead,
      );
      expect(scope.read(unlock), const Unlock.locked());
      await pumpEventQueue();
      unlockRefused(scope);
      await pumpEventQueue();
      expect(scope.read(unlock), const Unlock.refused());

      unlockAsked(scope);
      await pumpEventQueue();
      expect(scope.read(unlock), const Unlock.opened());
      expect(credential.asked, 0);
      scope.dispose();
    });
  });

  test("nothing is asked until the locked screen has been drawn", () async {
    final credential = CountingCredential(has: true, answer: true);
    final drawing = _Drawing();
    final scope = _scopeOf(credential, drawing: drawing);
    expect(scope.read(unlock), const Unlock.locked());
    await pumpEventQueue();
    expect(credential.asked, 1);

    lockAsked(scope);
    await pumpEventQueue();
    expect(scope.read(unlock), const Unlock.locked());
    expect(credential.asked, 1);

    drawing.draw();
    await pumpEventQueue();
    expect(credential.asked, 2);
    expect(scope.read(unlock), const Unlock.opened());
    scope.dispose();
  });

  test("an enforcement that will not answer leaves the app to ask", () async {
    final credential = CountingCredential(has: true, answer: true);
    final scope = _scopeOf(credential, enforcement: const _Unanswered());
    expect(scope.read(unlock), const Unlock.locked());
    await pumpEventQueue();
    expect(scope.read(unlock), const Unlock.opened());
    expect(credential.asked, 1);
    scope.dispose();
  });
}

Scope _scopeOf(
  PlatformCredential credential, {
  StoreEnforcement enforcement = const FixedStoreEnforcement(
    does: false,
    everyRead: false,
  ),
  Frames drawing = const DrawnFrames(),
}) => Scope(
  overrides: {
    unlock,
    platformCredential.overrideWith(
      Store<PlatformCredential>.accum((_) => credential),
    ),
    storeEnforcement.overrideWith(
      Store<StoreEnforcement>.accum((_) => enforcement),
    ),
    frames.overrideWith(Store<Frames>.accum((_) => drawing)),
    foregrounds.overrideWith(
      Store<Foregrounds>.accum((_) => TestForegrounds()),
    ),
  },
);

final class _Drawing implements Frames {
  final _drawn = Completer<void>();

  void draw() => _drawn.complete();

  @override
  Future<void> drawn() => _drawn.future;
}

final class _Unanswered implements StoreEnforcement {
  const _Unanswered();

  @override
  Future<bool> enforced() async => throw UnimplementedError("no such channel");

  @override
  Future<bool> asksEveryRead() async =>
      throw UnimplementedError("no such channel");
}
