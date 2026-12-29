import "dart:math";

import "package:caffeine/caffeine.dart";
import "package:flutter/material.dart";
import "package:flutter_test/flutter_test.dart";
import "package:ownsecret/app/widget/pieces.dart";
import "package:ownsecret/phrase/model/recognition.dart";
import "package:ownsecret/phrase/model/recovery_phrase.dart";
import "package:ownsecret/phrase/widget/phrase_check_screen.dart";
import "package:ownsecret/session/model/reach.dart";
import "package:ownsecret/session/store/session.dart";
import "package:ownsecret/you/widget/you_screen.dart";

import "fake/harness.dart";
import "fake/holder_steps.dart";
import "fake/screens.dart";
import "fake/steps.dart";

extension on WidgetTester {
  Future<(Harness, Holder)> held() async {
    final harness = (await runAsync(Harness.start))!;
    final ann = (await runAsync(() => harness.holderOn("ann@example.org")))!;
    return (harness, ann);
  }

  Future<void> checkWith(String words) async {
    await enterText(find.byType(TextFormField), words);
    await pump();
    await tap(find.text("Check"));
  }
}

void main() {
  testWidgets("stands beside the devices, export and import, and lock, "
      "and is offered with the server out of reach", (tester) async {
    final (harness, ann) = await tester.held();
    await tester.pumpWidget(ann.device.showing(const YouScreen()));
    await tester.pump();
    for (final beside in [
      "Your devices",
      "Twelve words",
      "Bring in, take out",
      "Lock now",
    ]) {
      expect(find.text(beside), findsOneWidget);
    }
    reachObserved(
      ann.device.scope,
      const Reach.unreachable("Cannot reach the server."),
    );
    await tester.pump();
    expect(
      tester
          .widget<WideCard>(find.widgetWithText(WideCard, "Twelve words"))
          .onTap,
      isNotNull,
    );
    await tester.runAsync(harness.stop);
    await tester.letGo(ann.device);
  });

  testWidgets("says whether the words are the account's", (tester) async {
    final (harness, ann) = await tester.held();
    await tester.open(ann.device.scope, const PhraseCheckScreen());

    await tester.checkWith(ann.phrase.text);
    await tester.settleUntil(() => find.text(Answer.theAccounts.said).hasFound);
    expect(find.text(Answer.theAccounts.said), findsOneWidget);

    await tester.checkWith(RecoveryPhrase.mint(Random(77)).text);
    await tester.settleUntil(
      () => find.text(Answer.notTheAccounts.said).hasFound,
    );
    expect(find.text(Answer.notTheAccounts.said), findsOneWidget);
    expect(find.text(Answer.theAccounts.said), findsNothing);

    await tester.checkWith("not a phrase");
    await tester.settleUntil(
      () => find.text(Answer.notTheAccounts.said).hasFound,
    );
    expect(find.text(Answer.notTheAccounts.said), findsOneWidget);

    await tester.runAsync(harness.stop);
    await tester.letGo(ann.device);
  });

  testWidgets("shows no words from before when opened again", (tester) async {
    final (harness, ann) = await tester.held();
    await tester.open(ann.device.scope, const PhraseCheckScreen());
    await tester.checkWith(ann.phrase.text);
    await tester.settleUntil(() => find.text(Answer.theAccounts.said).hasFound);

    await tester.tap(find.byTooltip("Close"));
    await tester.pumpAndSettle();
    await tester.tap(find.text("open"));
    await tester.pumpAndSettle();

    expect(find.text(ann.phrase.text), findsNothing);
    expect(
      tester.widget<EditableText>(find.byType(EditableText)).controller.text,
      isEmpty,
    );
    expect(find.text(Answer.theAccounts.said), findsNothing);
    await tester.runAsync(harness.stop);
    await tester.letGo(ann.device);
  });
}
