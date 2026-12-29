import "dart:async";
import "dart:io";

import "package:caffeine/caffeine.dart";
import "package:fast_immutable_collections/fast_immutable_collections.dart";
import "package:flutter/foundation.dart";
import "package:flutter/services.dart";
import "package:flutter/widgets.dart";
import "package:flutter_test/flutter_test.dart";
import "package:molt/molt.dart";
import "package:ownsecret/cipher/model/entry_content.dart";
import "package:ownsecret/client/model/client.dart";
import "package:ownsecret/devices/store/cut_off.dart";
import "package:ownsecret/entries/store/writes.dart";
import "package:ownsecret/fill/model/login_fields.dart";
import "package:ownsecret/fill/store/placeless.dart";
import "package:ownsecret/phrase/store/recognition.dart";
import "package:ownsecret/renewal/model/renewal_ask.dart";
import "package:ownsecret/renewal/store/renewal_ask.dart";
import "package:ownsecret/server/widget/server_screen.dart";
import "package:ownsecret/session/model/session.dart";
import "package:ownsecret/session/store/session.dart";
import "package:ownsecret/share/widget/shares_screen.dart";
import "package:ownsecret/signin/model/entrance.dart";
import "package:ownsecret/signin/model/joining.dart";
import "package:ownsecret/signin/store/entrance.dart";
import "package:ownsecret/signin/store/joining.dart";
import "package:ownsecret/signin/store/recovery.dart";
import "package:ownsecret/signin/store/sign_in.dart";
import "package:ownsecret/signup/model/sign_up.dart";
import "package:ownsecret/signup/store/sign_up.dart";
import "package:ownsecret/transfer/model/transfer.dart";
import "package:ownsecret/transfer/store/transfer.dart";
import "package:ownsecret/update/store/calm.dart";
import "package:ownsecret/update/store/updates_device.dart";

import "fake/entries.dart";
import "fake/harness.dart";
import "fake/holder_steps.dart";
import "fake/screens.dart";
import "fake/steps.dart";
import "support_flows_harness.dart";
import "support_move.dart";
import "support_screens_app.dart";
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
              case "silence":
                return silence.value.name;
              case "livesOn":
                return false;
              case "read":
                return {
                  "build": 2,
                  "version": "2",
                  "file": "release",
                  "size": 1,
                  "newer": true,
                };
              case "install":
                final given = call.arguments as Map<Object?, Object?>;
                installed.value = installed.value + 1;
                silently.value = given["silently"] == true;
                return true;
              case "restart":
                return null;
              case _:
                throw MissingPluginException();
            }
          });
    addTearDown(() => messenger.setMockMethodCallHandler(channel, null));
  }

  final ValueNotifier<double> idle = ValueNotifier(3600);

  final ValueNotifier<int> installed = ValueNotifier(0);

  final ValueNotifier<bool> silently = ValueNotifier(false);

  final ValueNotifier<Silence> silence = ValueNotifier(Silence.never);

  Future<void> isLeft() async {
    silence.value = Silence.now;
    await TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .handlePlatformMessage(
          "molt",
          const StandardMethodCodec().encodeMethodCall(
            const MethodCall("silence"),
          ),
          null,
        );
  }
}

final class OneRelease extends Feed {
  OneRelease() : super(push: Uri(), files: Uri());

  @override
  Stream<Uint8List?> listen() => Stream.multi((out) => out.add(Uint8List(1)));

  @override
  Stream<double> download(Release release, File to) async* {
    await to.writeAsBytes(const [1]);
    yield 1;
  }
}

final class SilentFeed extends Feed {
  SilentFeed() : super(push: Uri(), files: Uri());

  @override
  Stream<Uint8List?> listen() => Stream.multi((_) {});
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
    expect(scope.read(updateFree), isTrue);

    changingBegun(scope, "a page");
    await pumpEventQueue();
    expect(scope.read(updateFree), isFalse);
    expect(await installs(scope), isFalse);
    expect(machine.installed.value, 0);

    changingEnded(scope, "a page");
    await pumpEventQueue();
    expect(scope.read(updateFree), isTrue);
    expect(await installs(scope), isTrue);
  });

  test("an import or export under way holds an update back", () async {
    final (_, scope) = await standing();
    expect(scope.read(calm), isTrue);
    exportAsked(scope);
    await pumpEventQueue();
    expect(scope.read(updateFree), isFalse);
    transferForgotten(scope);
    await pumpEventQueue();
    expect(scope.read(updateFree), isTrue);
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

  test("a phone installs a release by itself once the app is left, and not "
      "while the phrase of a new account is shown", () async {
    final harness = await Harness.start();
    addTearDown(harness.stop);
    final machine = Machine()..silence.value = Silence.later;
    final scope = harness
        .device(
          also: {
            ...updates.where((held) => held != update),
            updateFeed.overrideWith(Store<Feed>.accum((_) => OneRelease())),
          },
        )
        .scope;
    await scope.until<Session, SessionSignedOut>(session);
    entranceOpened(scope, const Entrance.signingUp());
    signUpEmailTyped(scope, "ann@example.org");
    signUpServerTyped(scope, Harness.server.text);
    await pumpEventQueue();
    expect(scope.read(updateFree), isFalse);
    signUpSubmitted(scope);
    final shown = await scope.until<SignUp, SignUpReading>(signUp);
    await scope.until<Update, Available>(update);

    await machine.isLeft();
    await pumpEventQueue();
    expect(scope.read(updateFree), isFalse);
    signUpPhraseKept(scope);
    await scope.until<SignUp, SignUpConfirming>(signUp);
    expect(scope.read(updateFree), isFalse);
    expect(machine.installed.value, 0);

    await scope.giveTheWordsBack(shown.phrase);
    await scope.until<Session, SessionSignedIn>(session);
    await Harness.waitUntil(
      () => machine.installed.value > 0,
      "it was never installed",
    );
    expect(machine.silently.value, isTrue);
  });

  test("an address typed on the way in is not cut off, and does not stop a "
      "touch", () async {
    final (_, scope) = await standing();
    await scope.until<Session, SessionSignedOut>(session);
    expect(scope.read(updateFree), isTrue);
    signInServerTyped(scope, "https://vault.example.org");
    await pumpEventQueue();
    expect(scope.read(updateFree), isFalse);
    expect(await installs(scope), isTrue);
  });

  test("waiting to be let in and bringing an account back hold an update "
      "back", () async {
    final (harness, _) = await HarnessFlows.withAnn();
    final Device(:scope) = harness.device(name: "Second", seed: 2);
    await scope.until<Session, SessionSignedOut>(session);
    entranceOpened(scope, const Entrance.recovering());
    await pumpEventQueue();
    expect(scope.read(calm), isTrue);
    recoveryWordsTyped(scope, "abandon ability");
    await pumpEventQueue();
    expect(scope.read(calm), isFalse);
    entranceOpened(scope, const Entrance.signingIn());
    await pumpEventQueue();
    expect(scope.read(calm), isTrue);

    signInEmailTyped(scope, "ann@example.org");
    signInServerTyped(scope, Harness.server.text);
    signInJoinAsked(scope);
    await scope.until<Joining, JoiningWaiting>(joining);
    expect(scope.read(calm), isFalse);
    joinStepped(scope, const JoinStep.gaveUp());
    await scope.until<bool, bool>(calm, where: (now) => now);
  });

  test(
    "the twelve words hold an update back wherever they are typed",
    () async {
      final (_, ann) = await HarnessFlows.withAnn();
      final Device(:scope) = ann.device;
      await scope.until<bool, bool>(calm, where: (now) => now);
      phraseCheckTyped(scope, "abandon");
      await pumpEventQueue();
      expect(scope.read(calm), isFalse);
      phraseCheckLeft(scope);
      await pumpEventQueue();
      expect(scope.read(calm), isTrue);

      cutOffAsked(scope, (deviceId: "another", name: "Another"));
      await pumpEventQueue();
      expect(scope.read(calm), isTrue);
      cutOffWordsTyped(scope, "abandon");
      await pumpEventQueue();
      expect(scope.read(calm), isFalse);
      cutOffDropped(scope);
      await pumpEventQueue();
      expect(scope.read(calm), isTrue);
    },
  );

  test("the words that move an account hold an update back until it has "
      "moved", () async {
    final family = await Family.made();
    final first = family.first.started();
    final Device(:scope) = first;
    await scope.until<RenewalAsk, RenewalAsking>(renewalAsk);
    await scope.until<bool, bool>(calm, where: (now) => now);
    renewalWordsTyped(scope, "abandon");
    await pumpEventQueue();
    expect(scope.read(calm), isFalse);
    final held = <bool>[];
    final heard = scope.stream(renewalAsk).listen((now) {
      if (now is RenewalGiving) {
        held.add(scope.read(calm));
      }
    });
    addTearDown(heard.cancel);
    expect(await first.moves(family.ann), const RenewalAsk.held());
    expect(held, [false]);
    await scope.until<bool, bool>(calm, where: (now) => now);
  });

  test("a website typed for an entry holds an update back until it is "
      "saved", () async {
    final (_, ann) = await HarnessFlows.withAnn();
    final Device(:scope) = ann.device;
    const content = EntryContent(
      name: "Mail",
      fields: IListConst([
        EntryField(key: LoginFields.passwordKey, value: "swordfish"),
      ]),
    );
    final entryId = await ann.device.saved(content, 7);
    await scope.until<bool, bool>(calm, where: (now) => now);
    websiteTyped(scope, (entryId: entryId, address: "https://example.org"));
    await pumpEventQueue();
    expect(scope.read(calm), isFalse);
    entrySaved(scope, (
      entryId: entryId,
      content: content.placedAt("https://example.org"),
    ));
    await scope.until<bool, bool>(calm, where: (now) => now);
  });

  testWidgets("an app that updates itself starts when neither the server, nor "
      "the push service, nor the system's installer ever answers", (
    tester,
  ) async {
    const channel = MethodChannel("molt");
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      channel,
      (_) => Completer<Object?>().future,
    );
    addTearDown(
      () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        channel,
        null,
      ),
    );
    final harness = (await tester.runAsync(Harness.start))!;
    final hers = (await tester.runAsync(
      () => harness.holderOn("ann@example.org"),
    ))!.device;
    final silent = {
      ...updates,
      updateFeed.overrideWith(Store<Feed>.accum((_) => SilentFeed())),
    };
    for (final (store, shown) in [
      (null, "Make a new account"),
      (hers.store, "Secrets"),
    ]) {
      final device = harness.device(
        store: store,
        reachable: false,
        onScreen: true,
        also: silent,
      );
      final Device(:scope) = device;
      await tester.pumpWidget(KeyedSubtree(key: UniqueKey(), child: scope.app));
      await tester.settleUntil(() => shown.drawn);
      expect(find.text(shown), findsOne);
      expect(scope.read(update), const Update.current());
      for (final _ in Iterable<int>.generate(OwnSecretClient.callAttempts)) {
        await tester.pump(Screens.callLadder);
      }
      await tester.letGo(device);
    }
    await tester.closeApp(harness);
  });

  testWidgets("the pages for sharing and for the server hold updates back "
      "while they are open", (tester) async {
    final stage = await tester.staged();
    final scope = stage.hers.scope;
    for (final page in [
      SharesScreen(entryId: stage.entryId),
      const ServerScreen(),
    ]) {
      expect(scope.read(beingChanged), isEmpty);
      await tester.open(scope, page);
      expect(scope.read(beingChanged), hasLength(1));
      await tester.tap(find.byTooltip("Close"));
      await tester.pumpAndSettle();
      expect(scope.read(beingChanged), isEmpty);
    }
    await tester.leave(stage);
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
