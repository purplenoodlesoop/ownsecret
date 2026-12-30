import "package:fast_immutable_collections/fast_immutable_collections.dart";
import "package:flutter/material.dart";
import "package:flutter/services.dart";
import "package:flutter_test/flutter_test.dart";
import "package:ownsecret/app/theme.dart";
import "package:ownsecret/app/widget/card_page.dart";
import "package:ownsecret/app/widget/dock.dart";
import "package:ownsecret/phrase/widget/words_field.dart";

extension on WidgetTester {
  Future<ValueNotifier<String>> asked() async {
    final heard = ValueNotifier("");
    addTearDown(heard.dispose);
    await pumpWidget(
      MaterialApp(
        theme: Appearance.light.theme,
        home: CardPage(
          title: "Words",
          dock: [PillButton(label: "Go", onPressed: () {})],
          children: [
            WordsField(
              initial: const IListConst([]),
              onGiven: (given) => heard.value = given.join(" "),
            ),
          ],
        ),
      ),
    );
    await pumpAndSettle();
    return heard;
  }

  EditableText get field => widget(find.byType(EditableText));

  String get letters => field.controller.text.replaceAll("\u200B", "");

  Future<void> types(String text) async {
    await enterText(find.byType(EditableText), text);
    await pumpAndSettle();
  }

  Future<void> presses(LogicalKeyboardKey key) async {
    await sendKeyEvent(key);
    await pumpAndSettle();
  }
}

void main() {
  const phrase =
      "legal winner thank year wave sausage worth useful bottom action ripple "
      "yellow";

  const keyboards = TargetPlatformVariant({TargetPlatform.linux});

  testWidgets("Enter takes a word that is known by its letters, and Backspace "
      "brings it back", (tester) async {
    final heard = await tester.asked();
    await tester.types("lega");
    await tester.testTextInput.receiveAction(TextInputAction.next);
    await tester.pumpAndSettle();
    expect(find.text("Word 2 of 12"), findsOne);
    expect(tester.letters, isEmpty);
    expect(tester.field.focusNode.hasFocus, isTrue);

    await tester.presses(LogicalKeyboardKey.backspace);
    expect(find.text("Word 1 of 12"), findsOne);
    expect(tester.letters, "legal");
    expect(heard.value, "legal");
  }, variant: keyboards);

  testWidgets("a keyboard on the screen takes the last word back too, which "
      "tells of no key", (tester) async {
    await tester.asked();
    await tester.types("legal ");
    await tester.types("");
    expect(tester.letters, "legal");
    await tester.types("");
    expect(tester.letters, isEmpty);
    expect(find.text("Word 1 of 12"), findsOne);
  });

  testWidgets("a proposal is taken by a touch, and the field goes on", (
    tester,
  ) async {
    final heard = await tester.asked();
    await tester.types("tha");
    await tester.tap(find.text("thank"));
    await tester.pumpAndSettle();
    expect(heard.value, "thank");
    expect(find.text("Word 2 of 12"), findsOne);
    expect(tester.field.focusNode.hasFocus, isTrue);
  });

  testWidgets("after the twelfth no field is left, and a word is still "
      "changed", (tester) async {
    final heard = await tester.asked();
    await tester.types(phrase);
    expect(heard.value, phrase);
    expect(find.byType(EditableText), findsNothing);
    await tester.tap(find.textContaining("thank"));
    await tester.pumpAndSettle();
    await tester.types("zoo ");
    expect(heard.value, phrase.replaceFirst("thank", "zoo"));
  });

  testWidgets("the clipboard is emptied only when asked to", (tester) async {
    final set = <Object?>[];
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      SystemChannels.platform,
      (call) async => switch (call.method) {
        "Clipboard.getData" => {"text": phrase},
        "Clipboard.setData" => () {
          set.add(call.arguments);
        }(),
        _ => null,
      },
    );
    final heard = await tester.asked();
    await tester.tap(find.text("Paste"));
    await tester.pumpAndSettle();
    expect(heard.value, phrase);
    expect(set, isEmpty);
    await tester.tap(find.text("Clear it"));
    await tester.pumpAndSettle();
    expect(set, [
      {"text": ""},
    ]);
  });

  testWidgets("no keyboard learns a word, no service fills one in, and none "
      "is copied or undone back", (tester) async {
    final copied = <String>[];
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      SystemChannels.platform,
      (call) async {
        copied.add(call.method);
        return null;
      },
    );
    await tester.asked();
    final field = tester.field;
    expect(field.autocorrect, isFalse);
    expect(field.enableSuggestions, isFalse);
    expect(field.enableIMEPersonalizedLearning, isFalse);
    expect(field.autofillHints, isNull);

    await tester.types("legal ");
    await tester.types("win");
    await tester.pump(const Duration(seconds: 1));
    for (final key in [
      LogicalKeyboardKey.keyA,
      LogicalKeyboardKey.keyC,
      LogicalKeyboardKey.keyX,
      LogicalKeyboardKey.keyZ,
    ]) {
      await tester.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
      await tester.sendKeyEvent(key);
      await tester.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);
      await tester.pumpAndSettle();
    }
    expect(copied, isNot(contains("Clipboard.setData")));
    expect(tester.letters, "win");
  }, variant: keyboards);

  testWidgets("the words that were given are not read aloud", (tester) async {
    final semantics = tester.ensureSemantics();
    await tester.asked();
    await tester.types("legal ");
    expect(find.bySemanticsLabel(RegExp("legal")), findsNothing);
    expect(find.bySemanticsLabel(RegExp("Word 1, given")), findsOne);
    semantics.dispose();
  });

  testWidgets("on a small phone the proposals stand above the button", (
    tester,
  ) async {
    tester.view
      ..physicalSize = const Size(360, 640)
      ..devicePixelRatio = 1
      ..viewInsets = const FakeViewPadding(bottom: 260);
    addTearDown(tester.view.reset);
    await tester.asked();
    expect(
      tester.getRect(find.text("Paste")).bottom,
      lessThan(tester.getRect(find.text("Go")).top),
    );
    await tester.types(phrase.replaceFirst("thank", "thnak"));
    expect(
      tester.getRect(find.text("tank")).bottom,
      lessThan(tester.getRect(find.text("Go")).top),
    );
  });
}
