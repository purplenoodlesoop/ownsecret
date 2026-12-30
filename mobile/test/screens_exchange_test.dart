import "dart:math";

import "package:flutter/material.dart";
import "package:flutter_test/flutter_test.dart";
import "package:ownsecret/entries/widget/entries_screen.dart";
import "package:ownsecret/phrase/model/recognition.dart";
import "package:ownsecret/phrase/model/recovery_phrase.dart";
import "package:ownsecret/phrase/widget/words_field.dart";
import "package:ownsecret/renewal/model/renewal_ask.dart";
import "package:ownsecret/renewal/store/renewal_ask.dart";
import "package:ownsecret/share/widget/shares_screen.dart";

import "fake/exchange_steps.dart";
import "fake/screens.dart";
import "fake/sharing.dart";
import "fake/steps.dart";
import "support_move.dart";
import "support_screens_app.dart";

void main() {
  testWidgets("the same digits stand beside the waiting invitation and on "
      "the invitation itself", (tester) async {
    final given = (await tester.runAsync(Sharing.start))!;
    final digits = (await tester.runAsync(() async {
      await given.invited();
      return given.digitsOf(given.bob.email);
    }))!;
    await tester.pumpWidget(
      given.hers.scope.holding(SharesScreen(entryId: given.entryId)),
    );
    await tester.settleUntil(() => digits.hers.drawn);
    expect(find.text("Invitation waiting"), findsOne);
    expect(find.text(digits.hers), findsOne);
    // Her scope goes with the screen: what is still counting has to finish.
    await tester.turning(5);
    await tester.pumpWidget(const SizedBox.shrink());

    await tester.pumpWidget(given.his.showing(const EntriesScreen()));
    await tester.settleUntil(() => digits.his.drawn);
    expect(find.text("Shared by ann@example.org"), findsOne);
    expect(find.text(digits.his), findsOne);
    expect(digits.his, digits.hers);
    await tester.letGo(given.his);
    await tester.closeApp(given.harness);
  });

  testWidgets("the invite field suggests the addresses this account has "
      "invited", (tester) async {
    final given = (await tester.runAsync(Sharing.start))!;
    await tester.runAsync(given.invited);
    await tester.pumpWidget(
      given.hers.scope.holding(SharesScreen(entryId: given.entryId)),
    );
    await tester.settleUntil(() => "Invitation waiting".drawn);
    await tester.enterText(find.byType(TextField), "BO");
    await tester.settleUntil(
      () => find.text("bob@example.org").evaluate().length == 2,
    );
    expect(find.text("bob@example.org"), findsNWidgets(2));
    await tester.enterText(find.byType(TextField), "carl");
    await tester.frames();
    expect(find.text("bob@example.org"), findsOne);
    await tester.closeApp(given.harness);
  });

  testWidgets("the ask for the words says when they are not the account's, "
      "and can be put aside", (tester) async {
    final (family, first) = (await tester.runAsync(() async {
      final family = await Family.made();
      final first = family.first.started();
      await first.scope.until<RenewalAsk, RenewalAsking>(renewalAsk);
      return (family, first);
    }))!;
    await tester.pumpWidget(first.scope.app);
    await tester.settleUntil(() => "Not now".drawn);
    expect(find.text("Protect this account anew"), findsOne);
    await tester.enterText(
      find.descendant(
        of: find.byType(WordsField),
        matching: find.byType(EditableText),
      ),
      RecoveryPhrase.mint(Random(93)).text,
    );
    await tester.frames();
    await tester.tap(find.text("Give"));
    await tester.settleUntil(() => Answer.notTheAccounts.said.drawn);
    expect(find.text(Answer.notTheAccounts.said), findsOne);
    await tester.tap(find.text("Not now"));
    await tester.settleUntil(() => !"Not now".drawn);
    expect(find.text("Protect this account anew"), findsNothing);
    expect(find.text("Secrets"), findsOne);
    await tester.closeApp(family.harness);
  });
}
