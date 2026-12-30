import "dart:math";

import "package:caffeine/caffeine.dart";
import "package:fast_immutable_collections/fast_immutable_collections.dart";
import "package:flutter/material.dart";
import "package:flutter_test/flutter_test.dart";
import "package:ownsecret/client/model/call_failure.dart";
import "package:ownsecret/devices/model/devices.dart";
import "package:ownsecret/devices/store/devices.dart";
import "package:ownsecret/devices/widget/devices_screen.dart";
import "package:ownsecret/gen/ownsecret/v1/common.pb.dart" as pb;
import "package:ownsecret/phrase/model/recognition.dart";
import "package:ownsecret/phrase/model/recovery_phrase.dart";
import "package:ownsecret/session/model/reach.dart";
import "package:ownsecret/session/model/session.dart";
import "package:ownsecret/session/store/session.dart";

import "fake/harness.dart";
import "fake/holder_steps.dart";
import "fake/screens.dart";
import "fake/steps.dart";
import "support_screens_app.dart";

void main() {
  testWidgets("marks the device in hand and will not cut it off", (
    tester,
  ) async {
    final harness = (await tester.runAsync(Harness.start))!;
    final held = await tester.runAsync(harness.twoDevices);
    final (first, second, _) = held!;
    await tester.pumpWidget(first.scope.holding(const DevicesScreen()));
    await tester.runAsync(
      () => first.scope.until<Devices, DevicesListed>(
        devices,
        where: (listed) => listed.devices.length == 2,
      ),
    );
    await tester.frames();
    expect(find.text("First device"), findsOne);
    expect(find.text("This device"), findsOne);
    expect(find.byIcon(Icons.link_off), findsOne);
    await tester.tap(find.byIcon(Icons.link_off));
    await tester.frames();
    await tester.tap(find.text("Cancel"));
    await tester.frames();
    expect(second.scope.read(session), isA<SessionSignedIn>());
    expect(find.text("Second device"), findsOne);
    await tester.closeApp(harness);
  });

  testWidgets("makes leaving unavailable while the server is gone", (
    tester,
  ) async {
    final harness = (await tester.runAsync(Harness.start))!;
    final device = harness
        .device(
          also: {
            devices.overrideWith(
              Store<Devices>.accum(
                (_) => Devices.listed(
                  devices: IList<pb.Device>([
                    pb.Device(deviceId: "one", name: "First device"),
                  ]),
                  currentDeviceId: "one",
                ),
              ),
            ),
          },
        )
        .scope;
    await tester.pumpWidget(device.holding(const DevicesScreen()));
    reachObserved(device, const Reach.reachable());
    await tester.frames();
    expect(find.text("First device"), findsOne);
    expect(
      tester.widget<FilledButton>(find.byType(FilledButton)).onPressed,
      isNotNull,
    );
    reachObserved(device, const Reach.unreachable("Cannot reach the server."));
    await tester.frames();
    expect(find.byIcon(Icons.link_off), findsNothing);
    expect(
      tester.widget<FilledButton>(find.byType(FilledButton)).onPressed,
      isNull,
    );
    expect(
      tester.widget<TextButton>(find.byType(TextButton)).onPressed,
      isNull,
    );
    expect(find.text("Cannot reach the server."), findsOne);
    await tester.closeApp(harness);
  });

  testWidgets("says once that the server is away, and that it is tried again", (
    tester,
  ) async {
    final harness = (await tester.runAsync(Harness.start))!;
    final ann = (await tester.runAsync(
      () => harness.holderOn("ann@example.org"),
    ))!;
    final scope = ann.device.scope;
    await tester.runAsync(() => scope.until<Devices, DevicesListed>(devices));
    harness.faults.unheard.addAll(["ListDevices", "Watch"]);
    await tester.runAsync(() async {
      sessionSealed(scope);
      await scope.until<Devices, DevicesUnread>(devices);
      sessionRead(scope);
      await scope.until<Devices, DevicesFailed>(devices);
    });
    await tester.pumpWidget(scope.holding(const DevicesScreen()));
    await tester.settleUntil(() => CallFailure.unreachableReason.drawn);
    expect(find.text(CallFailure.unreachableReason), findsOne);
    await tester.tap(find.text("Try again"));
    await tester.settleUntil(() => "Reaching the server…".drawn);
    expect(find.text("Reaching the server…"), findsOne);
    expect(find.text(CallFailure.unreachableReason), findsNothing);
    harness.faults.unheard.clear();
    await tester.settleUntil(() => "This device".drawn);
    await tester.turning(40);
    expect(find.text("This device"), findsOne);
    await tester.closeApp(harness);
  });

  testWidgets("says what cutting a device off does not take back", (
    tester,
  ) async {
    final harness = (await tester.runAsync(Harness.start))!;
    final held = await tester.runAsync(harness.twoDevices);
    final (first, second, _) = held!;
    await tester.pumpWidget(first.scope.holding(const DevicesScreen()));
    await tester.runAsync(
      () => first.scope.until<Devices, DevicesListed>(
        devices,
        where: (listed) => listed.devices.length == 2,
      ),
    );
    await tester.frames();
    await tester.tap(find.byIcon(Icons.link_off));
    await tester.frames();
    expect(
      find.textContaining("does not take back anything it has already read"),
      findsOne,
    );
    await tester.tap(find.text("Cancel"));
    await tester.frames();
    expect(second.scope.read(session), isA<SessionSignedIn>());
    await tester.closeApp(harness);
  });

  testWidgets("asks for the twelve words before it cuts a device off, and "
      "says so when they are not this account's", (tester) async {
    final harness = (await tester.runAsync(Harness.start))!;
    final held = await tester.runAsync(harness.twoDevices);
    final (first, second, _) = held!;
    await tester.pumpWidget(first.scope.holding(const DevicesScreen()));
    await tester.runAsync(
      () => first.scope.until<Devices, DevicesListed>(
        devices,
        where: (listed) => listed.devices.length == 2,
      ),
    );
    await tester.frames();
    await tester.tap(find.byIcon(Icons.link_off));
    await tester.frames();
    await tester.tap(find.text("Cut off"));
    await tester.frames();
    expect(find.text("The twelve words"), findsOne);

    await tester.enterText(
      find.byType(TextFormField),
      RecoveryPhrase.mint(Random(77)).text,
    );
    await tester.frames();
    await tester.tap(find.text("Cut off").last);
    await tester.settleUntil(() => Answer.notTheAccounts.said.drawn);
    expect(find.text(Answer.notTheAccounts.said), findsOne);
    expect(second.scope.read(session), isA<SessionSignedIn>());
    await tester.closeApp(harness);
  });
}
