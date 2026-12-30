import "package:caffeine/caffeine.dart";
import "package:fast_immutable_collections/fast_immutable_collections.dart";
import "package:flutter/material.dart";
import "package:flutter_test/flutter_test.dart";
import "package:ownsecret/devices/model/approvals.dart";
import "package:ownsecret/devices/store/approvals.dart";
import "package:ownsecret/gen/ownsecret/v1/common.pb.dart" as pb;
import "package:ownsecret/signup/model/sign_up.dart";
import "package:ownsecret/signup/store/sign_up.dart";

import "fake/harness.dart";
import "fake/steps.dart";
import "support_screens_app.dart";

void main() {
  testWidgets("says why an address is not one", (tester) async {
    final harness = (await tester.runAsync(Harness.start))!;
    final device = harness.device().scope;
    await tester.pumpWidget(device.app);
    await tester.frames();
    await tester.tap(find.text("Make a new account"));
    await tester.frames();
    await tester.enterText(
      find.byType(TextFormField).at(0),
      Harness.server.text,
    );
    await tester.enterText(find.byType(TextFormField).at(1), "ann");
    await tester.tap(find.text("Continue"));
    await tester.frames();
    expect(find.text("An address is shaped like name@example.org."), findsOne);
    await tester.closeApp(harness);
  });

  testWidgets("shows the phrase once, and again only on the way back", (
    tester,
  ) async {
    final harness = (await tester.runAsync(Harness.start))!;
    final device = harness.device().scope;
    await tester.pumpWidget(device.app);
    await tester.frames();
    await tester.tap(find.text("Make a new account"));
    await tester.frames();
    await tester.enterText(
      find.byType(TextFormField).at(0),
      Harness.server.text,
    );
    await tester.enterText(find.byType(TextFormField).at(1), "ann@example.org");
    final shown = await tester.runAsync(() async {
      await tester.tap(find.text("Continue"));
      return device.until<SignUp, SignUpReading>(signUp);
    });
    await tester.frames();
    final word = shown!.phrase.words.first;
    expect(find.text("1  $word"), findsOne);
    await tester.scrollUntilVisible(find.text("I have written them down"), 100);
    await tester.tap(find.text("I have written them down"));
    await tester.frames();
    expect(find.text("1  $word"), findsNothing);
    expect(find.textContaining("Word "), findsWidgets);
    await tester.tap(find.text("Read the phrase again"));
    await tester.frames();
    expect(find.text("1  $word"), findsOne);
    await tester.closeApp(harness);
  });

  testWidgets("puts a device asking to join over whatever is on screen", (
    tester,
  ) async {
    final harness = (await tester.runAsync(Harness.start))!;
    final device = harness
        .device(
          also: {
            approvals.overrideWith(
              Store<Approvals>.accum(
                (_) => Approvals(
                  waiting: IList<Asking>([
                    Asking(
                      request: pb.JoinRequest(
                        joinRequestId: "one",
                        device: pb.NewDevice(name: "Second device"),
                      ),
                      code: "123456",
                    ),
                  ]),
                ),
              ),
            ),
          },
        )
        .scope;
    await tester.pumpWidget(device.app);
    await tester.frames();
    expect(
      find.text("Second device is asking to join this account."),
      findsOne,
    );
    expect(find.text("123456"), findsOne);
    expect(find.text("Let it in"), findsOne);
    await tester.closeApp(harness);
  });
}
