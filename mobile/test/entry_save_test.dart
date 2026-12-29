import "dart:math";

import "package:flutter/material.dart";
import "package:flutter_test/flutter_test.dart";
import "package:ownsecret/cipher/model/entry_content.dart";
import "package:ownsecret/client/model/call_failure.dart";
import "package:ownsecret/entries/model/entry.dart";
import "package:ownsecret/entries/widget/entry_screen.dart";

import "fake/screens.dart";
import "fake/steps.dart";
import "support_screens_entry.dart";

void main() {
  testWidgets("leaving a changed entry warns, and can be answered either way", (
    tester,
  ) async {
    final stage = await tester.staged();
    await tester.open(stage.hers.scope, EntryScreen(entryId: stage.entryId));
    await tester.enterText(find.byType(EditableText).first, "Household mail");
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip("Back"));
    await tester.pumpAndSettle();
    expect(find.text("Leave without saving?"), findsOneWidget);

    await tester.tap(find.text("Cancel"));
    await tester.pumpAndSettle();
    expect(find.byType(EntryScreen), findsOneWidget);

    await tester.tap(find.byTooltip("Back"));
    await tester.pumpAndSettle();
    await tester.tap(find.text("Leave"));
    await tester.pumpAndSettle();
    expect(find.byType(EntryScreen), findsNothing);
    await tester.leave(stage);
  });

  testWidgets("deleting a field is confirmed, and cancelling changes nothing", (
    tester,
  ) async {
    final stage = await tester.staged();
    await tester.open(stage.hers.scope, EntryScreen(entryId: stage.entryId));
    expect(find.byType(EditableText), findsNWidgets(3));

    await tester.tap(find.byTooltip("Delete field"));
    await tester.pumpAndSettle();
    await tester.tap(find.text("Cancel"));
    await tester.pumpAndSettle();
    expect(find.byType(EditableText), findsNWidgets(3));

    await tester.tap(find.byTooltip("Delete field"));
    await tester.pumpAndSettle();
    await tester.tap(find.text("Delete"));
    await tester.pumpAndSettle();
    expect(find.byType(EditableText), findsNWidgets(1));
    await tester.leave(stage);
  });

  testWidgets("the save waits for a change, and greys again once it is saved", (
    tester,
  ) async {
    final stage = await tester.staged();
    await tester.open(stage.hers.scope, EntryScreen(entryId: stage.entryId));
    expect(tester.saveOffered, isFalse);

    await tester.enterText(find.byType(EditableText).first, "Household mail");
    await tester.pumpAndSettle();
    expect(tester.saveOffered, isTrue);

    await tester.enterText(find.byType(EditableText).first, "Mail");
    await tester.pumpAndSettle();
    expect(tester.saveOffered, isFalse);

    await tester.enterText(find.byType(EditableText).at(1), "Login");
    await tester.pumpAndSettle();
    expect(tester.saveOffered, isTrue);

    await tester.enterText(find.byType(EditableText).at(1), "Username");
    await tester.pumpAndSettle();
    expect(tester.saveOffered, isFalse);

    await tester.enterText(find.byType(EditableText).at(2), "haddock");
    await tester.pumpAndSettle();
    expect(tester.saveOffered, isTrue);

    await tester.tap(find.byTooltip("Save"));
    await tester.settleUntil(() => !tester.saveOffered);
    expect(tester.saveOffered, isFalse);
    await tester.leave(stage);
  });

  testWidgets("an entry being added offers its save from the moment it opens", (
    tester,
  ) async {
    final stage = await tester.staged();
    final added = VaultEntry.mintId(Random(42));
    await tester.open(stage.hers.scope, EntryScreen(entryId: added));
    expect(tester.saveOffered, isTrue);

    await tester.tap(find.byTooltip("Save"));
    await tester.settleUntil(() => !tester.saveOffered);
    expect(tester.saveOffered, isFalse);
    expect(
      stage.hers.entriesHeld
          .where((entry) => entry.entryId == added)
          .single
          .content,
      EntryContent.blank,
    );
    await tester.leave(stage);
  });

  testWidgets("leaving an entry being added, untouched, warns about nothing", (
    tester,
  ) async {
    final stage = await tester.staged();
    await tester.open(
      stage.hers.scope,
      EntryScreen(entryId: VaultEntry.mintId(Random(43))),
    );
    await tester.tap(find.byTooltip("Back"));
    await tester.pumpAndSettle();
    expect(find.text("Leave without saving?"), findsNothing);
    expect(find.byType(EntryScreen), findsNothing);
    await tester.leave(stage);
  });

  testWidgets("with the server out of reach, the save is greyed either way", (
    tester,
  ) async {
    final stage = await tester.staged();
    final cutOff = (await tester.runAsync(stage.unreachable))!;
    await tester.pumpWidget(
      cutOff.showing(const EntryScreen(entryId: "nothing yet")),
    );
    await tester.settleUntil(() => CallFailure.unreachableReason.drawn);
    expect(tester.saveOffered, isFalse);

    await tester.enterText(find.byType(EditableText).first, "Household mail");
    await tester.pumpAndSettle();
    expect(tester.saveOffered, isFalse);
    expect(EntryStage.unreachableNotice, findsOneWidget);
    await tester.leave(stage);
  });
}
