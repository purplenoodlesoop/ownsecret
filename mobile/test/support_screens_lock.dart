import "package:flutter/material.dart";
import "package:flutter_caffeine/flutter_caffeine.dart";
import "package:flutter_test/flutter_test.dart";
import "package:ownsecret/app/widget/app_frame.dart";
import "package:ownsecret/app/widget/root_screen.dart";
import "package:ownsecret/session/model/device_store.dart";
import "package:ownsecret/session/model/kept.dart";
import "package:ownsecret/session/model/readiness.dart";
import "package:ownsecret/session/model/session.dart";
import "package:ownsecret/signup/model/new_account.dart";
import "package:ownsecret/you/widget/you_screen.dart";

import "fake/credential.dart";
import "fake/enforcement.dart";
import "fake/entries.dart";
import "fake/harness.dart";
import "fake/holder_steps.dart";
import "fake/screens.dart";

final class AskingDeviceStore implements DeviceStore {
  AskingDeviceStore(
    this.held,
    this.credential, {
    required this.asks,
    this.forgettable = false,
  });

  final DeviceStore held;

  final AskedCredential credential;

  final StoreAsking asks;

  @override
  final bool forgettable;

  final ValueNotifier<int> _reads = ValueNotifier(0);

  int get reads => _reads.value;

  bool get _asking =>
      asks == StoreAsking.everyRead ||
      (asks == StoreAsking.firstRead && reads == 0);

  @override
  Future<Kept> read() async {
    if (_asking && !await credential.ask("Unlock OwnSecret")) {
      return const Kept.refused();
    }
    _reads.value = reads + 1;
    return held.read();
  }

  @override
  Future<void> keep(SessionSignedIn session) => held.keep(session);

  @override
  Future<void> begin(NewAccount account) => held.begin(account);

  @override
  Future<void> giveUp() => held.giveUp();

  @override
  Future<void> wipe() => held.wipe();

  @override
  Future<bool> holdsAnother(String deviceId) => held.holdsAnother(deviceId);

  @override
  Future<Readiness> ready(String named) => held.ready(named);
}

final class Launched {
  const Launched({
    required this.harness,
    required this.shown,
    required this.store,
    required this.entryId,
  });

  final Harness harness;

  final Device shown;

  final AskingDeviceStore store;

  final String entryId;
}

extension LockLaunch on WidgetTester {
  Future<void> toYou() async {
    final leaving = Navigator.of(element(find.text("Mail")))
        .push(MaterialPageRoute<void>(builder: (_) => const YouScreen()));
    addTearDown(leaving.ignore);
    await pumpAndSettle();
  }

  Future<(Harness, Device)> launched(
    AskedCredential credential, {
    StoreAsking asks = StoreAsking.never,
  }) async {
    final held = await launchedOn(credential, asks: asks);
    return (held.harness, held.shown);
  }

  Future<Launched> launchedOn(
    AskedCredential credential, {
    required StoreAsking asks,
    bool forgettable = false,
  }) async {
    final harness = (await runAsync(Harness.start))!;
    final (holder, entryId) = (await runAsync(() async {
      final ann = await harness.holderOn("ann@example.org", name: "Hers");
      final saved = await ann.device.saved(
        "Mail".named("Username", "swordfish"),
        40,
      );
      return (ann, saved);
    }))!;
    final store = AskingDeviceStore(
      holder.device.store,
      credential,
      asks: asks,
      forgettable: forgettable,
    );
    final shown = harness.device(
      store: asks == StoreAsking.never ? holder.device.store : store,
      onScreen: true,
      asks: asks,
      credential: credential,
    );
    await pumpWidget(shown.framed(const RootScreen()));
    return Launched(
      harness: harness,
      shown: shown,
      store: store,
      entryId: entryId,
    );
  }

  Future<void> everyChance(AskedCredential credential) =>
      settleUntil(() => credential.waiting > 0);
}

extension Framed on Device {
  Widget framed(Widget screen) => Caffeine(
    scopeFactory: (_) => scope.fork(),
    child: MaterialApp(
      home: screen,
      builder: (context, child) =>
          AppFrame(child: child ?? const SizedBox.shrink()),
    ),
  );
}
