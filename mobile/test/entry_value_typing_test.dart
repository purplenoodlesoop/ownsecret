import "package:fast_immutable_collections/fast_immutable_collections.dart";
import "package:flutter/material.dart";
import "package:flutter_test/flutter_test.dart";
import "package:ownsecret/cipher/model/entry_content.dart";
import "package:ownsecret/entries/model/draft.dart";
import "package:ownsecret/entries/widget/entry_screen.dart";

import "fake/screens.dart";
import "support_screens_entry.dart";

void main() {
  testWidgets("no keyboard rewrites, suggests or learns a value", (
    tester,
  ) async {
    final stage = await tester.staged();
    await tester.open(stage.hers.scope, EntryScreen(entryId: stage.entryId));
    final field = tester.widget<EditableText>(find.byType(EditableText).at(2));
    expect(field.autocorrect, isFalse);
    expect(field.enableSuggestions, isFalse);
    expect(field.enableIMEPersonalizedLearning, isFalse);
    expect(field.smartDashesType, SmartDashesType.disabled);
    expect(field.smartQuotesType, SmartQuotesType.disabled);
    await tester.leave(stage);
  });

  test("only a field that came as an open one is shown", () {
    final held = EntryDraft.of(
      EntryContent(
        fields: [
          const EntryField(key: "Login", value: "ann", shown: true),
          const EntryField(key: "Password", value: "swordfish"),
        ].toIList(),
      ),
    );
    expect(held.shows(0), isTrue);
    expect(held.shows(1), isFalse);
    expect(held.valued(0, "bob").shows(0), isTrue);
  });
}
