import "dart:io";
import "dart:typed_data";

import "package:caffeine/caffeine.dart";
import "package:flutter/foundation.dart";
import "package:flutter/services.dart";
import "package:flutter_test/flutter_test.dart";
import "package:molt/molt.dart";
import "package:ownsecret/transfer/model/transfer.dart";
import "package:ownsecret/transfer/store/transfer.dart";
import "package:ownsecret/update/store/calm.dart";
import "package:ownsecret/update/store/updates_device.dart";

import "fake/harness.dart";
import "fake/screens.dart";
import "support_screens_entry.dart";

final class Machine {
  Machine() {
    const channel = MethodChannel("molt");
    final messenger =
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          ..setMockMethodCallHandler(channel, (call) async {
            switch (call.method) {
              case "idle":
                return idle.value;
              case "install":
                installed.value = installed.value + 1;
                return true;
              case _:
                throw MissingPluginException();
            }
          });
    addTearDown(() => messenger.setMockMethodCallHandler(channel, null));
  }

  final ValueNotifier<double> idle = ValueNotifier(3600);

  final ValueNotifier<int> installed = ValueNotifier(0);
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  Future<(Machine, Scope)> standing() async {
    final harness = await Harness.start();
    addTearDown(harness.stop);
    final machine = Machine();
    final scope = harness
        .device(
          also: {
            ...updates,
            update.overrideWith(
              Store<Update>.accum((_) => const Update.current()),
            ),
            transfer.overrideWith(
              Store<Transfer>.accum((ctx) {
                ctx.on(exportAsked).set((_) => const Transfer.working());
                ctx.on(transferForgotten).set((_) => const Transfer.idle());
                return const Transfer.idle();
              }),
            ),
          },
        )
        .scope;
    return (machine, scope);
  }

  Future<bool> installs(Scope scope) =>
      scope.read(updateInstaller).install(Uint8List(0), File("release"));

  test("nothing is looked for but in a released app", () async {
    final (_, scope) = await standing();
    expect(scope.read(updatesOffered), isFalse);
    expect(scope.read(updateReady), isFalse);
  });

  test("a Mac left alone takes an update, but not while an entry is being "
      "changed", () async {
    final (machine, scope) = await standing();
    final unattended = scope.read(updateUnattended);
    expect(await unattended(), isTrue);

    changingBegun(scope, "a page");
    await pumpEventQueue();
    expect(await unattended(), isFalse);
    expect(await installs(scope), isFalse);
    expect(machine.installed.value, 0);

    changingEnded(scope, "a page");
    await pumpEventQueue();
    expect(await unattended(), isTrue);
    expect(await installs(scope), isTrue);
  });

  test("an import or export under way holds an update back", () async {
    final (_, scope) = await standing();
    expect(scope.read(calm), isTrue);
    exportAsked(scope);
    await pumpEventQueue();
    expect(await scope.read(updateUnattended)(), isFalse);
    transferForgotten(scope);
    await pumpEventQueue();
    expect(await scope.read(updateUnattended)(), isTrue);
  });

  test("whoever comes back during the download is left alone, and whoever "
      "touched it need not be away", () async {
    final (machine, scope) = await standing();
    expect(scope.read(updateAsked), isFalse);
    machine.idle.value = 1;
    expect(await installs(scope), isFalse);

    updateTapped(scope);
    await pumpEventQueue();
    expect(await installs(scope), isTrue);
    changingBegun(scope, "a page");
    await pumpEventQueue();
    expect(await installs(scope), isFalse);
  });

  testWidgets(
    "an entry holds updates back for as long as it is being changed",
    (tester) async {
      final stage = await tester.staged();
      final scope = stage.hers.scope;
      expect(scope.read(beingChanged), isEmpty);
      await tester.changing(stage);
      expect(scope.read(beingChanged), hasLength(1));
      await tester.tap(find.byTooltip("Close"));
      await tester.pumpAndSettle();
      expect(find.text("Change"), findsOneWidget);
      expect(scope.read(beingChanged), isEmpty);
      await tester.leave(stage);
    },
  );
}
