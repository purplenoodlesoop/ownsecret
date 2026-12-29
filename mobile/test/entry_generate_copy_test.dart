import "package:flutter/material.dart";
import "package:flutter/services.dart";
import "package:flutter_test/flutter_test.dart";
import "package:ownsecret/entries/widget/clipboard.dart";
import "package:ownsecret/entries/widget/entry_screen.dart";

import "fake/screens.dart";
import "support_screens_entry.dart";
import "support_screens_link.dart";

void main() {
  testWidgets("a value field offers to generate until it holds text", (
    tester,
  ) async {
    final stage = await tester.staged();
    await tester.open(
      stage.hers.scope,
      const EntryScreen(entryId: "nothing yet"),
    );
    expect(find.byIcon(Icons.casino_outlined), findsOneWidget);
    expect(find.byIcon(Icons.copy_outlined), findsNothing);

    await tester.enterText(find.byType(EditableText).at(2), "swordfish");
    await tester.pumpAndSettle();
    expect(find.byIcon(Icons.copy_outlined), findsOneWidget);
    expect(find.byIcon(Icons.casino_outlined), findsNothing);

    await tester.enterText(find.byType(EditableText).at(2), "");
    await tester.pumpAndSettle();
    expect(find.byIcon(Icons.casino_outlined), findsOneWidget);
    await tester.leave(stage);
  });

  testWidgets("a generated value reaches the field only once it is taken", (
    tester,
  ) async {
    final stage = await tester.staged();
    await tester.open(
      stage.hers.scope,
      const EntryScreen(entryId: "nothing yet"),
    );
    await tester.tap(find.byIcon(Icons.casino_outlined));
    await tester.pumpAndSettle();
    final first = tester
        .widget<SelectableText>(find.byType(SelectableText))
        .data;
    await tester.tap(find.text("Re-roll"));
    await tester.pumpAndSettle();
    final second = tester
        .widget<SelectableText>(find.byType(SelectableText))
        .data;
    expect(second, isNot(first));

    await tester.tapAt(const Offset(10, 10));
    await tester.pumpAndSettle();
    expect(tester.fieldAt(2).controller.text, "");

    await tester.tap(find.byIcon(Icons.casino_outlined));
    await tester.pumpAndSettle();
    final taken = tester
        .widget<SelectableText>(find.byType(SelectableText))
        .data;
    await tester.tap(find.text("Use this"));
    await tester.pumpAndSettle();
    expect(tester.fieldAt(2).controller.text, taken);
    await tester.leave(stage);
  });

  testWidgets("an entry shared with this account is read-only and copyable", (
    tester,
  ) async {
    final copied = tester.copiesTaken();
    final stage = await tester.staged();
    await tester.open(
      stage.his.scope,
      EntryScreen(entryId: stage.entryId, shared: true),
    );
    expect(find.text("Change"), findsNothing);
    expect(find.text("Delete this entry"), findsNothing);
    expect(find.byTooltip("Shared with"), findsNothing);
    expect(find.text("Drop"), findsOneWidget);
    expect(find.text("Add field"), findsNothing);
    expect(find.byTooltip("Show"), findsNothing);
    expect(find.byType(EditableText), findsNothing);

    expect(find.text("•••••••••"), findsOneWidget);
    await tester.tap(find.text("Username"));
    await tester.pump(const Duration(milliseconds: 20));
    expect(find.text("Copied"), findsOneWidget);
    expect(find.text("•••••••••"), findsOneWidget);
    expect(copied.single.arguments, "swordfish");
    await tester.leave(stage);
  });

  testWidgets("a copied value goes onto the clipboard marked sensitive", (
    tester,
  ) async {
    final stage = await tester.staged();
    final asked = <MethodCall>[];
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      SensitiveClipboard.platform.channel,
      (call) async {
        asked.add(call);
        return null;
      },
    );
    await tester.changing(stage);
    await tester.tap(find.byIcon(Icons.copy_outlined));
    await tester.pumpAndSettle();
    expect(asked.single.method, SensitiveClipboard.copyMethod);
    expect(asked.single.arguments, "swordfish");
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      SensitiveClipboard.platform.channel,
      null,
    );
    await tester.leave(stage);
  });

  testWidgets("touching a card copies it and says so, and an eye shows what "
      "is hidden", (tester) async {
    final copied = tester.copiesTaken();
    final stage = await tester.staged();
    await tester.open(stage.hers.scope, EntryScreen(entryId: stage.entryId));
    expect(find.text("•••••••••"), findsOneWidget);

    await tester.tap(find.text("Username"));
    await tester.pump(const Duration(milliseconds: 20));
    expect(find.text("Copied"), findsOneWidget);
    expect(copied.single.method, SensitiveClipboard.copyMethod);
    expect(copied.single.arguments, "swordfish");
    await tester.pumpAndSettle();
    expect(find.text("Copied"), findsNothing);

    await tester.tap(find.byTooltip("Show"));
    await tester.pumpAndSettle();
    expect(find.text("swordfish"), findsOneWidget);
    await tester.tap(find.byTooltip("Hide"));
    await tester.pumpAndSettle();
    expect(find.text("swordfish"), findsNothing);

    await tester.tap(find.byTooltip("Show"));
    await tester.pumpAndSettle();
    await tester.tap(find.text("Change"));
    await tester.pumpAndSettle();
    expect(tester.shownAt(2), "•••••••••");
    await tester.leave(stage);
  });

  testWidgets("a platform with no such mark is handed the value all the same", (
    tester,
  ) async {
    final stage = await tester.staged();
    final asked = <MethodCall>[];
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      SensitiveClipboard.platform.channel,
      (call) async => throw MissingPluginException(),
    );
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      SystemChannels.platform,
      (call) async {
        asked.add(call);
        return null;
      },
    );
    await tester.changing(stage);
    await tester.tap(find.byIcon(Icons.copy_outlined));
    await tester.pumpAndSettle();
    final copied = asked.where((call) => call.method == "Clipboard.setData");
    expect(copied.single.arguments, containsPair("text", "swordfish"));
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      SystemChannels.platform,
      null,
    );
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      SensitiveClipboard.platform.channel,
      null,
    );
    await tester.leave(stage);
  });
}
