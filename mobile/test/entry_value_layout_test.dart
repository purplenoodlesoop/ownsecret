import "package:caffeine/caffeine.dart";
import "package:flutter/material.dart";
import "package:flutter_test/flutter_test.dart";
import "package:ownsecret/cipher/model/entry_content.dart";
import "package:ownsecret/entries/store/writes.dart";
import "package:ownsecret/entries/widget/entry_screen.dart";

import "fake/entries.dart";
import "fake/screens.dart";
import "fake/steps.dart";
import "support_screens_entry.dart";

void main() {
  testWidgets("a value holding no line break stands beside its key", (
    tester,
  ) async {
    final stage = await tester.staged();
    await tester.open(stage.hers.scope, EntryScreen(entryId: stage.entryId));
    final key = tester.getRect(find.byType(EditableText).at(1));
    final masked = tester.getRect(find.byType(EditableText).at(2));
    expect(masked.left, greaterThan(key.right));
    expect(masked.top, lessThan(key.bottom));

    await tester.tap(find.byType(EditableText).at(2));
    await tester.pumpAndSettle();
    final editing = tester.getRect(find.byType(EditableText).at(2));
    expect(editing.left, moreOrLessEquals(masked.left));
    expect(editing.top, moreOrLessEquals(masked.top));
    expect(editing.height, moreOrLessEquals(masked.height));
    await tester.leave(stage);
  });

  testWidgets("an empty value stands beside its key", (tester) async {
    final stage = await tester.staged();
    await tester.open(
      stage.hers.scope,
      const EntryScreen(entryId: "nothing yet"),
    );
    final key = tester.getRect(find.byType(EditableText).at(1));
    final value = tester.getRect(find.byType(EditableText).at(2));
    expect(value.left, greaterThan(key.right));
    expect(value.top, lessThan(key.bottom));
    await tester.leave(stage);
  });

  testWidgets("a line break puts the value under its key, and losing it "
      "puts it back beside", (tester) async {
    final stage = await tester.staged();
    await tester.open(stage.hers.scope, EntryScreen(entryId: stage.entryId));
    final one = tester.getRect(find.byType(EditableText).at(2));

    await tester.enterText(find.byType(EditableText).at(2), "one\ntwo");
    await tester.pumpAndSettle();
    final broken = tester.getRect(find.byType(EditableText).at(1));
    final two = tester.getRect(find.byType(EditableText).at(2));
    expect(two.top, greaterThanOrEqualTo(broken.bottom));
    expect(two.left, moreOrLessEquals(broken.left));
    expect(two.height, greaterThan(one.height));
    expect(tester.shownAt(2), "one\ntwo");

    await tester.enterText(find.byType(EditableText).at(2), "one\ntwo\nthree");
    await tester.pumpAndSettle();
    final three = tester.getRect(find.byType(EditableText).at(2));
    expect(
      three.height - two.height,
      moreOrLessEquals(two.height - one.height),
    );

    await tester.enterText(find.byType(EditableText).at(2), "one two");
    await tester.pumpAndSettle();
    final whole = tester.getRect(find.byType(EditableText).at(1));
    final again = tester.getRect(find.byType(EditableText).at(2));
    expect(again.left, greaterThan(whole.right));
    expect(again.top, lessThan(whole.bottom));
    expect(again.height, moreOrLessEquals(one.height));
    expect(tester.shownAt(2), "one two");
    await tester.leave(stage);
  });

  testWidgets("tapping into a field leaves the value where it stands", (
    tester,
  ) async {
    final stage = await tester.staged();
    await tester.open(stage.hers.scope, EntryScreen(entryId: stage.entryId));
    await tester.enterText(find.byType(EditableText).at(2), "one\ntwo");
    await tester.pumpAndSettle();
    final editing = tester.getRect(find.byType(EditableText).at(2));

    await tester.tap(find.byType(EditableText).first);
    await tester.pumpAndSettle();
    final masked = tester.getRect(find.byType(EditableText).at(2));
    expect(masked.left, moreOrLessEquals(editing.left));
    expect(masked.top, moreOrLessEquals(editing.top));
    expect(masked.height, moreOrLessEquals(editing.height));

    await tester.tap(find.byType(EditableText).at(2));
    await tester.pumpAndSettle();
    final again = tester.getRect(find.byType(EditableText).at(2));
    expect(again.left, moreOrLessEquals(editing.left));
    expect(again.top, moreOrLessEquals(editing.top));
    expect(again.height, moreOrLessEquals(editing.height));
    await tester.leave(stage);
  });

  testWidgets("a shared entry's value stands by that same rule", (
    tester,
  ) async {
    final stage = await tester.staged();
    await tester.open(
      stage.his.scope,
      EntryScreen(entryId: stage.entryId, shared: true),
    );
    final key = tester.getRect(find.byType(EditableText).at(1));
    final beside = tester.getRect(find.byType(EditableText).at(2));
    expect(beside.left, greaterThan(key.right));
    expect(beside.top, lessThan(key.bottom));

    await tester.runAsync(() async {
      entrySaved(stage.hers.scope, (
        entryId: stage.entryId,
        content: "Mail".named("Username", "one\ntwo"),
      ));
      await stage.his.untilListed(
        (held) => held.any(
          (entry) => entry.content.fields.whereType<EntryText>().any(
            (field) => field.value.contains("\n"),
          ),
        ),
      );
    });
    await tester.settleUntil(() => tester.shownAt(2) == "•••\n•••");
    final broken = tester.getRect(find.byType(EditableText).at(1));
    final under = tester.getRect(find.byType(EditableText).at(2));
    expect(under.top, greaterThanOrEqualTo(broken.bottom));
    expect(under.left, moreOrLessEquals(broken.left));
    await tester.leave(stage);
  });
}
