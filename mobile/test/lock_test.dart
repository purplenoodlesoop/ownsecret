import "package:flutter/material.dart";
import "package:flutter_test/flutter_test.dart";
import "package:ownsecret/entries/store/entries.dart";
import "package:ownsecret/session/model/session.dart";
import "package:ownsecret/session/store/session.dart";
import "package:ownsecret/unlock/model/unlock.dart";

import "fake/credential.dart";
import "fake/screens.dart";
import "support_screens_lock.dart";

void main() {
  testWidgets("the entries appear as soon as the credential is accepted", (
    tester,
  ) async {
    final credential = AskedCredential();
    final (harness, shown) = await tester.launched(credential);
    await tester.settleUntil(() => credential.waiting > 0);
    expect("Mail".drawn, isFalse);

    credential.answer(given: true);
    await tester.settleUntil(() => "Mail".drawn);
    expect(find.text("Mail"), findsOneWidget);

    await tester.runAsync(harness.stop);
    await tester.letGo(shown);
  });

  testWidgets("a minute away seals the entries until it is given again", (
    tester,
  ) async {
    final credential = AskedCredential();
    final (harness, shown) = await tester.launched(credential);
    await tester.settleUntil(() => credential.waiting > 0);
    credential.answer(given: true);
    await tester.settleUntil(() => "Mail".drawn);

    shown.resumes.resume(away: Unlock.absence);
    await tester.settleUntil(() => credential.waiting > 0);
    expect("Mail".drawn, isFalse);

    credential.answer(given: true);
    await tester.settleUntil(() => "Mail".drawn);
    expect(find.text("Mail"), findsOneWidget);

    await tester.runAsync(harness.stop);
    await tester.letGo(shown);
  });

  testWidgets("coming back sooner asks nothing and shows the entries still", (
    tester,
  ) async {
    final credential = AskedCredential();
    final (harness, shown) = await tester.launched(credential);
    await tester.settleUntil(() => credential.waiting > 0);
    credential.answer(given: true);
    await tester.settleUntil(() => "Mail".drawn);

    shown.resumes.resume(away: Unlock.absence - const Duration(seconds: 1));
    await tester.everyChance(credential);
    expect(credential.waiting, 0);
    expect(find.text("Mail"), findsOneWidget);

    await tester.runAsync(harness.stop);
    await tester.letGo(shown);
  });

  testWidgets("the lock stands beside the devices and the export and import", (
    tester,
  ) async {
    final credential = AskedCredential();
    final (harness, shown) = await tester.launched(credential);
    await tester.settleUntil(() => credential.waiting > 0);
    credential.answer(given: true);
    await tester.settleUntil(() => "Mail".drawn);

    final bar = find.descendant(
      of: find.byType(AppBar),
      matching: find.byType(IconButton),
    );
    expect(
      find.descendant(of: bar, matching: find.byTooltip("Devices")),
      findsOneWidget,
    );
    expect(
      find.descendant(of: bar, matching: find.byTooltip("Export and import")),
      findsOneWidget,
    );
    expect(
      find.descendant(of: bar, matching: find.byTooltip("Lock")),
      findsOneWidget,
    );

    await tester.runAsync(harness.stop);
    await tester.letGo(shown);
  });

  testWidgets("locking asks for the credential with nothing in front of it", (
    tester,
  ) async {
    final credential = AskedCredential();
    final (harness, shown) = await tester.launched(credential);
    await tester.settleUntil(() => credential.waiting > 0);
    credential.answer(given: true);
    await tester.settleUntil(() => "Mail".drawn);

    await tester.tap(find.byTooltip("Lock"));
    await tester.settleUntil(() => credential.waiting > 0);
    await tester.pump();
    expect(find.byType(AlertDialog), findsNothing);
    expect(credential.waiting, 1);
    expect("Mail".drawn, isFalse);
    expect(shown.scope.read(session), isA<SessionUnread>());
    expect(shown.scope.read(entries).held, isEmpty);

    credential.answer(given: true);
    await tester.settleUntil(() => "Mail".drawn);
    expect(find.text("Mail"), findsOneWidget);

    await tester.runAsync(harness.stop);
    await tester.letGo(shown);
  });

  testWidgets("a credential refused after locking leaves the app locked", (
    tester,
  ) async {
    final credential = AskedCredential();
    final (harness, shown) = await tester.launched(credential);
    await tester.settleUntil(() => credential.waiting > 0);
    credential.answer(given: true);
    await tester.settleUntil(() => "Mail".drawn);

    await tester.tap(find.byTooltip("Lock"));
    await tester.settleUntil(() => credential.waiting > 0);
    credential.answer(given: false);
    await tester.settleUntil(() => "OwnSecret is locked.".drawn);
    expect("Mail".drawn, isFalse);

    await tester.tap(find.text("Try again"));
    await tester.settleUntil(() => credential.waiting > 0);
    credential.answer(given: true);
    await tester.settleUntil(() => "Mail".drawn);
    expect(find.text("Mail"), findsOneWidget);

    await tester.runAsync(harness.stop);
    await tester.letGo(shown);
  });
}
