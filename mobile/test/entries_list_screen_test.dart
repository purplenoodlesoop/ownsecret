import "package:flutter/material.dart";
import "package:flutter_test/flutter_test.dart";
import "package:ownsecret/app/widget/root_screen.dart";
import "package:ownsecret/client/model/call_failure.dart";
import "package:ownsecret/entries/model/entry.dart";
import "package:ownsecret/entries/widget/entries_screen.dart";
import "package:ownsecret/entries/widget/entry_rows.dart";

import "fake/entries.dart";
import "fake/screens.dart";
import "support_screens_entry.dart";

void main() {
  testWidgets("with the server out of reach, adding is unavailable", (
    tester,
  ) async {
    final stage = await tester.staged();
    final cutOff = (await tester.runAsync(stage.unreachable))!;
    await tester.pumpWidget(cutOff.showing(const EntriesScreen()));
    await tester.settleUntil(() => CallFailure.unreachableReason.drawn);
    expect(EntryStage.unreachableNotice, findsOneWidget);
    expect(
      tester
          .widget<FloatingActionButton>(
            find.widgetWithText(FloatingActionButton, "Add entry"),
          )
          .onPressed,
      isNull,
    );
    await tester.leave(stage);
  });

  testWidgets("the control that adds an entry floats over the list", (
    tester,
  ) async {
    final stage = await tester.staged();
    await tester.pumpWidget(stage.hers.showing(const EntriesScreen()));
    await tester.settleUntil(() => "Mail".drawn);
    expect(
      tester.widget<Scaffold>(find.byType(Scaffold)).floatingActionButton,
      isNotNull,
    );
    expect(
      tester
          .getRect(find.widgetWithText(FloatingActionButton, "Add entry"))
          .overlaps(tester.getRect(find.byType(EntryRows))),
      isTrue,
    );
    await tester.leave(stage);
  });

  testWidgets("the app follows the account's stream from the screen it opens", (
    tester,
  ) async {
    final stage = await tester.staged();
    final shown = stage.harness.device(store: stage.hers.store, onScreen: true);
    await tester.pumpWidget(shown.showing(const RootScreen()));
    await tester.settleUntil(() => "Mail".drawn);
    expect(find.text("Mail"), findsOneWidget);
    await tester.runAsync(() => stage.hers.saved("Router".named(), 11));
    await tester.settleUntil(() => "Router".drawn);
    expect(find.text("Router"), findsOneWidget);
    await tester.leave(stage);
    await tester.letGo(shown);
  });

  testWidgets("the list marks a shared entry and names an unnamed one", (
    tester,
  ) async {
    final stage = await tester.staged();
    await tester.pumpWidget(stage.his.showing(const EntriesScreen()));
    await tester.settleUntil(() => EntryStage.sharedRow.drawn);
    expect(find.text(EntryStage.sharedRow), findsOneWidget);
    expect(find.text(VaultEntry.unnamed), findsOneWidget);
    expect(find.text("Mail"), findsOneWidget);
    await tester.leave(stage);
  });

  testWidgets("each entry is a card carrying its name and its field count", (
    tester,
  ) async {
    final stage = await tester.staged();
    await tester.pumpWidget(stage.hers.showing(const EntriesScreen()));
    await tester.settleUntil(() => "Mail".drawn);
    final card = find.ancestor(
      of: find.text("Mail"),
      matching: find.byType(Card),
    );
    expect(card, findsOneWidget);
    expect(
      find.descendant(of: card, matching: find.text("1 field")),
      findsOneWidget,
    );
    await tester.leave(stage);
  });

  testWidgets("a search holding text carries the control that empties it", (
    tester,
  ) async {
    final stage = await tester.staged();
    await tester.runAsync(() => stage.hers.saved("Router".named(), 47));
    await tester.pumpWidget(stage.hers.showing(const EntriesScreen()));
    await tester.settleUntil(() => "Router".drawn);
    expect(find.byTooltip("Clear search"), findsNothing);

    await tester.enterText(find.byType(EditableText).first, "Mail");
    await tester.settleUntil(() => !"Router".drawn);
    expect(find.byTooltip("Clear search"), findsOneWidget);

    await tester.tap(find.byTooltip("Clear search"));
    await tester.settleUntil(() => "Router".drawn);
    expect(find.byTooltip("Clear search"), findsNothing);
    expect(tester.fieldAt(0).controller.text, "");
    await tester.leave(stage);
  });
}
