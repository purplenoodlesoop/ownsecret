import "package:flutter/material.dart";
import "package:flutter_test/flutter_test.dart";
import "package:ownsecret/client/model/call_failure.dart";
import "package:ownsecret/entries/widget/entries_screen.dart";

import "fake/screens.dart";
import "fake/steps.dart";
import "support_screens_entry.dart";

void main() {
  testWidgets("an invitation waiting offers the two ways of answering it", (
    tester,
  ) async {
    final stage = await tester.staged();
    final waiting = (await tester.runAsync(
      () => stage.anotherInvited(seed: 7, saved: 44),
    ))!;
    await tester.pumpWidget(waiting.showing(const EntriesScreen()));
    await tester.settleUntil(() => "Shared by ann@example.org".drawn);
    expect(find.text("Bank"), findsOneWidget);
    expect(find.byTooltip("Accept"), findsOneWidget);
    expect(find.byTooltip("Decline"), findsOneWidget);

    await tester.tap(find.byTooltip("Decline"));
    await tester.pumpAndSettle();
    expect(find.text("Decline this invitation?"), findsOneWidget);
    await tester.tap(find.text("Cancel"));
    await tester.pumpAndSettle();
    expect(find.text("Bank"), findsOneWidget);
    await tester.letGo(waiting);
    await tester.leave(stage);
  });

  testWidgets("with the server out of reach, answering one is unavailable", (
    tester,
  ) async {
    final stage = await tester.staged();
    final gone = (await tester.runAsync(() async {
      final second = await stage.anotherInvited(seed: 7, saved: 45);
      final away = stage.harness.device(
        store: second.store,
        cache: second.cache,
        reachable: false,
      );
      await away.untilInvited((held) => held.length == 1);
      await second.dispose();
      return away;
    }))!;
    await tester.pumpWidget(gone.showing(const EntriesScreen()));
    await tester.settleUntil(() => CallFailure.unreachableReason.drawn);
    expect(find.text("Bank"), findsOneWidget);
    expect(tester.pressable("Accept"), isFalse);
    expect(tester.pressable("Decline"), isFalse);
    expect(EntryStage.unreachableNotice, findsOneWidget);
    await tester.letGo(gone);
    await tester.leave(stage);
  });

  testWidgets("the number above the list is what the account holds", (
    tester,
  ) async {
    final stage = await tester.staged();
    final waiting = (await tester.runAsync(
      () => stage.anotherInvited(seed: 8, saved: 46),
    ))!;
    await tester.pumpWidget(waiting.showing(const EntriesScreen()));
    await tester.settleUntil(() => "Bank".drawn);
    expect(find.text("2 entries"), findsOneWidget);

    await tester.enterText(find.byType(EditableText).first, "Mail");
    await tester.settleUntil(() => !"Bank".drawn);
    expect(find.text("2 entries"), findsOneWidget);
    await tester.letGo(waiting);
    await tester.leave(stage);
  });
}
