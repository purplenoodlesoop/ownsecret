import "dart:math";

import "package:flutter/widgets.dart";
import "package:flutter_test/flutter_test.dart";
import "package:ownsecret/entries/model/entry.dart";
import "package:ownsecret/entries/model/kind.dart";
import "package:ownsecret/entries/widget/entry_screen.dart";
import "package:ownsecret/fill/model/login_fields.dart";

import "fake/screens.dart";
import "fake/steps.dart";
import "support_screens_entry.dart";

void main() {
  testWidgets("a password made for a new login is shown and can be made anew, "
      "until it is saved", (tester) async {
    final stage = await tester.staged();
    final added = VaultEntry.mintId(Random(44));
    await tester.open(
      stage.hers.scope,
      EntryScreen(entryId: added, kind: EntryKind.login.name),
    );
    final first = tester.fieldAt(6).controller.text;
    expect(tester.shownAt(6), first);

    await tester.tap(find.byTooltip("Another one"));
    await tester.pumpAndSettle();
    final second = tester.fieldAt(6).controller.text;
    expect(second, isNot(first));
    expect(tester.shownAt(6), second);

    await tester.enterText(find.byType(EditableText).at(2), "a.example");
    await tester.tap(find.text("Save"));
    await tester.settleUntil(() => "Change".drawn);
    expect(find.text(second), findsNothing);
    final kept = stage.hers.entriesHeld
        .singleWhere((entry) => entry.entryId == added)
        .content;
    expect(kept.password, second);
    expect(kept.sites.single.host, "a.example");
    await tester.leave(stage);
  });
}
