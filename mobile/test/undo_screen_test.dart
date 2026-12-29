import "package:caffeine/caffeine.dart";
import "package:flutter/material.dart";
import "package:flutter_caffeine/flutter_caffeine.dart";
import "package:flutter_test/flutter_test.dart";
import "package:ownsecret/app/store/router.dart";

import "fake/entries.dart";
import "fake/harness.dart";
import "fake/screens.dart";
import "fake/steps.dart";

void main() {
  Widget app(Scope scope) => Caffeine(
    scopeFactory: (_) => scope.fork(),
    child: Builder(
      builder: (context) =>
          MaterialApp.router(routerConfig: context.state(router).config()),
    ),
  );

  testWidgets("an earlier version is seen and brought back, and so is a "
      "deleted entry", (tester) async {
    final harness = (await tester.runAsync(Harness.start))!;
    final ann = (await tester.runAsync(() async {
      final device = harness.device();
      await device.scope.signUpWith("ann@example.org");
      await device.saved("Mail".named("Key", "swordfish"), 3);
      return device;
    }))!;
    await tester.pumpWidget(app(ann.scope));
    await tester.settleUntil(() => "Mail".drawn);
    await tester.tap(find.text("Mail"));
    await tester.settleUntil(() => "Earlier versions".drawn);
    await tester.tap(find.text("Change"));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(EditableText).at(2), "haddock");
    await tester.pumpAndSettle();
    await tester.tap(find.text("Save"));
    await tester.settleUntil(() => "Earlier versions".drawn);
    expect(find.text("haddock"), findsNothing);

    await tester.tap(find.text("Earlier versions"));
    await tester.settleUntil(
      () => find.byIcon(Icons.history_rounded).evaluate().isNotEmpty,
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byIcon(Icons.history_rounded));
    await tester.settleUntil(() => "Bring back".drawn);
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip("Show"));
    await tester.pumpAndSettle();
    expect(find.text("swordfish"), findsOne);
    await tester.tap(find.text("Bring back"));
    await tester.settleUntil(() => ann.entriesHeld.single.version == 3);
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip("Show"));
    await tester.pumpAndSettle();
    expect(find.text("swordfish"), findsOne);

    await tester.tap(find.text("Change"));
    await tester.pumpAndSettle();
    await tester.tap(find.text("Delete this entry"));
    await tester.pumpAndSettle();
    expect(find.textContaining("For 30 days"), findsOne);
    await tester.tap(find.text("Delete"));
    await tester.settleUntil(() => "Nothing here yet.".drawn);
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip("You"));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(find.text("Deleted entries"), 100);
    await tester.tap(find.text("Deleted entries"));
    await tester.settleUntil(() => "30 days left".drawn);
    await tester.tap(find.text("Mail"));
    await tester.settleUntil(() => "Bring back".drawn);
    await tester.pumpAndSettle();
    await tester.tap(find.text("Bring back"));
    await tester.settleUntil(() => ann.entriesHeld.length == 1);
    await tester.settleUntil(() => "Nothing has been deleted lately.".drawn);
    expect(ann.entriesHeld.single.content, "Mail".named("Key", "swordfish"));
    await tester.letGo(ann);
    await tester.runAsync(harness.stop);
  });
}
