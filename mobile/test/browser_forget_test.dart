import "package:caffeine/caffeine.dart";
import "package:flutter_test/flutter_test.dart";
import "package:ownsecret/session/model/kept.dart";
import "package:ownsecret/session/model/session.dart";
import "package:ownsecret/session/store/session.dart";
import "package:ownsecret/unlock/model/unlock.dart";
import "package:ownsecret/unlock/store/unlock.dart";

import "fake/credential.dart";
import "fake/enforcement.dart";
import "fake/screens.dart";
import "support_screens_lock.dart";

void main() {
  testWidgets("a browser refused its passkey keeps what it holds", (
    tester,
  ) async {
    final credential = AskedCredential();
    final launched = await tester.launchedOn(
      credential,
      asks: StoreAsking.everyRead,
      forgettable: true,
    );
    await tester.settleUntil(() => credential.waiting > 0);
    credential.answer(given: false);
    await tester.settleUntil(() => "Forget this browser".drawn);
    expect("Mail".drawn, isFalse);

    await tester.tap(find.text("Try again"));
    await tester.settleUntil(() => credential.waiting > 0);
    credential.answer(given: true);
    await tester.settleUntil(() => "Mail".drawn);

    await tester.runAsync(launched.harness.stop);
    await tester.letGo(launched.shown);
  });

  testWidgets("forgetting the browser wipes what it holds and shows sign-in", (
    tester,
  ) async {
    final credential = AskedCredential();
    final launched = await tester.launchedOn(
      credential,
      asks: StoreAsking.everyRead,
      forgettable: true,
    );
    await tester.settleUntil(() => credential.waiting > 0);
    credential.answer(given: true);
    await tester.settleUntil(() => "Mail".drawn);
    expect(await tester.runAsync(launched.shown.cache.read), isNotNull);

    lockAsked(launched.shown.scope);
    await tester.settleUntil(() => credential.waiting > 0);
    credential.answer(given: false);
    await tester.settleUntil(() => "Forget this browser".drawn);

    await tester.tap(find.text("Forget this browser"));
    await tester.settleUntil(() => "Use the recovery phrase".drawn);
    expect("Ask a signed-in device to let this one in".drawn, isTrue);
    expect(launched.shown.scope.read(session), const Session.signedOut());
    expect(launched.shown.scope.read(unlock), const Unlock.opened());
    expect(
      await tester.runAsync(launched.store.held.read),
      const Kept.read(Session.signedOut()),
    );
    expect(await tester.runAsync(launched.shown.cache.read), isNull);

    await tester.runAsync(launched.harness.stop);
    await tester.letGo(launched.shown);
  });

  testWidgets("a device that is no browser is never offered forgetting", (
    tester,
  ) async {
    final credential = AskedCredential();
    final launched = await tester.launchedOn(
      credential,
      asks: StoreAsking.everyRead,
    );
    await tester.settleUntil(() => credential.waiting > 0);
    credential.answer(given: false);
    await tester.settleUntil(() => "OwnSecret is locked.".drawn);
    expect("Forget this browser".drawn, isFalse);

    sessionForgotten(launched.shown.scope);
    await tester.pump();
    expect(launched.shown.scope.read(unlock), const Unlock.refused());
    expect(
      await tester.runAsync(launched.store.held.read),
      isNot(const Kept.read(Session.signedOut())),
    );

    await tester.runAsync(launched.harness.stop);
    await tester.letGo(launched.shown);
  });
}
