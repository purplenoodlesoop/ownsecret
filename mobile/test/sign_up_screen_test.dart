import "package:caffeine/caffeine.dart";
import "package:flutter/material.dart";
import "package:flutter_test/flutter_test.dart";
import "package:grpc/grpc.dart";
import "package:ownsecret/phrase/model/recovery_phrase.dart";
import "package:ownsecret/signin/model/entrance.dart";
import "package:ownsecret/signin/store/entrance.dart";
import "package:ownsecret/signup/model/sign_up.dart";
import "package:ownsecret/signup/store/sign_up.dart";

import "fake/device_store.dart";
import "fake/harness.dart";
import "fake/screens.dart";
import "fake/signing_up.dart";
import "support_screens_app.dart";

extension on WidgetTester {
  Future<(Harness, RecoveryPhrase)> refused(MemoryDeviceStore store) async {
    final harness = (await runAsync(Harness.start))!;
    final Device(:scope) = harness.device(store: store);
    harness.faults.refusing["CreateAccount"] =
        const GrpcError.resourceExhausted("Asked for too often.");
    entranceOpened(scope, const Entrance.signingUp());
    await pumpWidget(scope.app);
    final phrase = (await runAsync(() async {
      final phrase = await scope.wordsGiven();
      await scope.setBack(phrase);
      return phrase;
    }))!;
    await frames();
    return (harness, phrase);
  }
}

void main() {
  testWidgets(
    "a refusal that can pass leaves the words on the screen, and only "
    "an answered question gives them up",
    (tester) async {
      final (harness, phrase) = await tester.refused(MemoryDeviceStore());
      expect(find.textContaining("too often"), findsOne);
      expect(find.text("Try again"), findsOne);
      await tester.tap(find.byTooltip("Back"));
      await tester.frames();
      expect(find.text("1  ${phrase.words.first}"), findsOne);

      await tester.tap(find.byTooltip("Back"));
      await tester.frames();
      expect(find.textContaining("twelve words"), findsWidgets);
      await tester.tap(find.text("Cancel"));
      await tester.frames();
      expect(find.text("1  ${phrase.words.first}"), findsOne);

      await tester.tap(find.byTooltip("Back"));
      await tester.frames();
      await tester.tap(find.text("Begin again"));
      await tester.frames();
      expect(find.text("ann@example.org"), findsOne);
      expect(find.text("Continue"), findsOne);
      await tester.closeApp(harness);
    },
  );

  testWidgets("an app opened again says for whom it goes on, and offers to try "
      "again", (tester) async {
    final store = MemoryDeviceStore();
    final (harness, _) = await tester.refused(store);
    await tester.pumpWidget(const SizedBox.shrink());
    final Device(:scope) = harness.device(store: store, seed: 2);
    await tester.pumpWidget(scope.app);
    await tester.settleUntil(() => "Try again".drawn);
    expect(find.textContaining("ann@example.org"), findsOne);
    expect(scope.read(signUp), isA<SignUpGoingOn>());
    await tester.closeApp(harness);
  });
}
