import "package:flutter_test/flutter_test.dart";
import "package:ownsecret/session/model/session.dart";
import "package:ownsecret/session/store/session.dart";
import "package:ownsecret/unlock/model/unlock.dart";

import "fake/credential.dart";
import "fake/enforcement.dart";
import "fake/screens.dart";
import "support_screens_lock.dart";

void main() {
  testWidgets("a store that asks for itself is asked once and no more", (
    tester,
  ) async {
    final credential = AskedCredential();
    final (harness, shown) = await tester.launched(
      credential,
      asks: StoreAsking.everyRead,
    );
    await tester.settleUntil(() => credential.waiting > 0);
    expect("Mail".drawn, isFalse);

    credential.answer(given: true);
    await tester.settleUntil(() => "Mail".drawn);
    expect(credential.askings, 1);
    expect(find.text("Mail"), findsOneWidget);

    await tester.runAsync(harness.stop);
    await tester.letGo(shown);
  });

  testWidgets("a store that refuses leaves the app where a launch stands", (
    tester,
  ) async {
    final credential = AskedCredential();
    final (harness, shown) = await tester.launched(
      credential,
      asks: StoreAsking.everyRead,
    );
    await tester.settleUntil(() => credential.waiting > 0);

    credential.answer(given: false);
    await tester.settleUntil(() => "OwnSecret is locked.".drawn);
    expect("Mail".drawn, isFalse);
    expect(shown.scope.read(session), isA<SessionUnread>());

    await tester.tap(find.text("Try again"));
    await tester.settleUntil(() => credential.waiting > 0);
    credential.answer(given: true);
    await tester.settleUntil(() => "Mail".drawn);
    expect(credential.askings, 2);

    await tester.runAsync(harness.stop);
    await tester.letGo(shown);
  });

  testWidgets("a minute away asks the store again, and it alone", (
    tester,
  ) async {
    final credential = AskedCredential();
    final (harness, shown) = await tester.launched(
      credential,
      asks: StoreAsking.everyRead,
    );
    await tester.settleUntil(() => credential.waiting > 0);
    credential.answer(given: true);
    await tester.settleUntil(() => "Mail".drawn);

    shown.resumes.resume(away: Unlock.absence);
    await tester.settleUntil(() => credential.waiting > 0);
    expect("Mail".drawn, isFalse);

    credential.answer(given: true);
    await tester.settleUntil(() => "Mail".drawn);
    expect(credential.askings, 2);

    await tester.runAsync(harness.stop);
    await tester.letGo(shown);
  });
}
