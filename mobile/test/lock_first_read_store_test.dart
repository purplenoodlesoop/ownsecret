import "package:flutter/material.dart";
import "package:flutter_test/flutter_test.dart";
import "package:ownsecret/entries/widget/entry_screen.dart";
import "package:ownsecret/session/store/session.dart";
import "package:ownsecret/unlock/model/unlock.dart";

import "fake/credential.dart";
import "fake/enforcement.dart";
import "fake/screens.dart";
import "support_screens_lock.dart";

void main() {
  testWidgets("the lock control reads the store again behind the credential", (
    tester,
  ) async {
    final credential = AskedCredential();
    final launch = await tester.launchedOn(
      credential,
      asks: StoreAsking.firstRead,
    );
    await tester.settleUntil(() => credential.waiting > 0);
    credential.answer(given: true);
    await tester.settleUntil(() => "Mail".drawn);
    expect(launch.store.reads, 1);

    await tester.toYou();
    await tester.tap(find.text("Lock now"));
    await tester.settleUntil(() => credential.waiting > 0);
    expect("Mail".drawn, isFalse);
    expect(launch.shown.scope.read(session).held, isNull);
    expect(launch.store.reads, 1);

    credential.answer(given: true);
    await tester.settleUntil(() => "Mail".drawn);
    expect(launch.store.reads, 2);
    expect(credential.askings, 2);

    await tester.runAsync(launch.harness.stop);
    await tester.letGo(launch.shown);
  });

  testWidgets("a minute away reads the store again behind the credential", (
    tester,
  ) async {
    final credential = AskedCredential();
    final launch = await tester.launchedOn(
      credential,
      asks: StoreAsking.firstRead,
    );
    await tester.settleUntil(() => credential.waiting > 0);
    credential.answer(given: true);
    await tester.settleUntil(() => "Mail".drawn);

    launch.shown.resumes.resume(away: Unlock.absence);
    await tester.settleUntil(() => credential.waiting > 0);
    expect("Mail".drawn, isFalse);
    expect(launch.shown.scope.read(session).held, isNull);

    credential.answer(given: true);
    await tester.settleUntil(() => "Mail".drawn);
    expect(launch.store.reads, 2);
    expect(credential.askings, 2);

    await tester.runAsync(launch.harness.stop);
    await tester.letGo(launch.shown);
  });

  testWidgets("a credential refused after locking leaves the app locked", (
    tester,
  ) async {
    final credential = AskedCredential();
    final launch = await tester.launchedOn(
      credential,
      asks: StoreAsking.firstRead,
    );
    await tester.settleUntil(() => credential.waiting > 0);
    credential.answer(given: true);
    await tester.settleUntil(() => "Mail".drawn);

    await tester.toYou();
    await tester.tap(find.text("Lock now"));
    await tester.settleUntil(() => credential.waiting > 0);
    credential.answer(given: false);
    await tester.settleUntil(() => "OwnSecret is locked.".drawn);
    expect("Mail".drawn, isFalse);
    expect(launch.shown.scope.read(session).held, isNull);

    await tester.tap(find.text("Try again"));
    await tester.settleUntil(() => credential.waiting > 0);
    expect("Mail".drawn, isFalse);
    credential.answer(given: true);
    await tester.settleUntil(() => "Mail".drawn);
    expect(launch.store.reads, 2);

    await tester.runAsync(launch.harness.stop);
    await tester.letGo(launch.shown);
  });

  for (final asks in StoreAsking.values) {
    testWidgets(
      "an open entry leaves the screen a minute away (${asks.name})",
      (tester) async {
        final credential = AskedCredential();
        final launch = await tester.launchedOn(credential, asks: asks);
        await tester.settleUntil(() => credential.waiting > 0);
        credential.answer(given: true);
        await tester.settleUntil(() => "Mail".drawn);
        Navigator.of(tester.element(find.text("Mail"))).push(
          MaterialPageRoute<void>(
            builder: (_) => EntryScreen(entryId: launch.entryId),
          ),
        );
        await tester.settleUntil(() => "Username".drawn);

        launch.shown.resumes.resume(away: Unlock.absence);
        await tester.settleUntil(() => credential.waiting > 0);
        expect("Mail".drawn, isFalse);
        expect("Username".drawn, isFalse);
        expect(find.byType(EntryScreen, skipOffstage: false), findsOneWidget);

        credential.answer(given: true);
        await tester.settleUntil(() => "Username".drawn);

        await tester.runAsync(launch.harness.stop);
        await tester.letGo(launch.shown);
      },
    );
  }
}
