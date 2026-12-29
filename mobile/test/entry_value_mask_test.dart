import "package:flutter/material.dart";
import "package:flutter_test/flutter_test.dart";
import "package:ownsecret/entries/widget/entry_screen.dart";

import "fake/screens.dart";
import "support_screens_entry.dart";

void main() {
  testWidgets("a value reads as dots until its field is being edited", (
    tester,
  ) async {
    final stage = await tester.staged();
    await tester.changing(stage);
    expect(tester.shownAt(2), "•••••••••");

    await tester.tap(find.byType(EditableText).at(2));
    await tester.pumpAndSettle();
    expect(tester.shownAt(2), "swordfish");

    await tester.tap(find.byType(EditableText).first);
    await tester.pumpAndSettle();
    expect(tester.shownAt(2), "•••••••••");
    await tester.leave(stage);
  });

  testWidgets("a masked value keeps the shape of the text it holds", (
    tester,
  ) async {
    final stage = await tester.staged();
    await tester.changing(stage);
    await tester.enterText(find.byType(EditableText).at(2), "one\nthree");
    await tester.pumpAndSettle();
    final editing = tester.getRect(EntryStage.valueField);

    await tester.tap(find.byType(EditableText).first);
    await tester.pumpAndSettle();
    expect(tester.shownAt(2), "•••\n•••••");
    final masked = tester.getRect(EntryStage.valueField);
    expect(masked.height, moreOrLessEquals(editing.height));
    expect(masked.top, moreOrLessEquals(editing.top));
    await tester.leave(stage);
  });

  testWidgets("a value holding no line break stands on one line however long", (
    tester,
  ) async {
    final stage = await tester.staged();
    await tester.changing(stage);
    final oneLine = tester.getRect(EntryStage.valueField).height;

    await tester.enterText(find.byType(EditableText).at(2), "x" * 400);
    await tester.pumpAndSettle();
    expect(
      tester.getRect(EntryStage.valueField).height,
      moreOrLessEquals(oneLine),
    );

    await tester.tap(find.byType(EditableText).first);
    await tester.pumpAndSettle();
    expect(
      tester.getRect(EntryStage.valueField).height,
      moreOrLessEquals(oneLine),
    );
    await tester.leave(stage);
  });

  testWidgets("a value takes a line break, and keeps it once saved", (
    tester,
  ) async {
    final stage = await tester.staged();
    await tester.changing(stage);
    final asked = tester.widget<TextField>(
      find.descendant(
        of: EntryStage.valueField,
        matching: find.byType(TextField),
      ),
    );
    expect(asked.maxLines, isNull);
    expect(asked.keyboardType, TextInputType.multiline);
    expect(asked.textInputAction, TextInputAction.newline);

    await tester.enterText(find.byType(EditableText).at(2), "one\ntwo");
    await tester.pumpAndSettle();
    await tester.tap(find.text("Save"));
    await tester.settleUntil(() => "•••\n•••".drawn);

    await tester.tap(find.byTooltip("Close"));
    await tester.pumpAndSettle();
    await tester.tap(find.text("open"));
    await tester.pumpAndSettle();
    expect(find.text("•••\n•••"), findsOneWidget);
    await tester.leave(stage);
  });

  testWidgets("the cursor moved straight on reads the value it arrived at", (
    tester,
  ) async {
    final stage = await tester.staged();
    await tester.open(
      stage.hers.scope,
      const EntryScreen(entryId: "nothing yet"),
    );
    await tester.tap(find.text("Add field"));
    await tester.pumpAndSettle();
    await tester.tap(find.text("Text"));
    await tester.pumpAndSettle();
    expect(find.byType(EditableText), findsNWidgets(5));

    await tester.enterText(find.byType(EditableText).at(2), "first");
    await tester.enterText(find.byType(EditableText).at(4), "second");
    await tester.pumpAndSettle();

    await tester.tap(find.byType(EditableText).at(2));
    await tester.pumpAndSettle();
    expect(tester.shownAt(2), "first");
    expect(tester.shownAt(4), "••••••");

    await tester.tap(find.byType(EditableText).at(4));
    await tester.pumpAndSettle();
    expect(tester.shownAt(4), "second");
    expect(tester.shownAt(2), "•••••");
    await tester.leave(stage);
  });
}
