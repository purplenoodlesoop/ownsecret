import "dart:async";

import "package:caffeine/caffeine.dart";
import "package:flutter_test/flutter_test.dart";
import "package:ownsecret/cipher/model/bytes.dart";
import "package:ownsecret/cipher/model/cipher.dart";
import "package:ownsecret/link/model/link_address.dart";
import "package:ownsecret/renewal/model/renewal_ask.dart";
import "package:ownsecret/renewal/store/renewal_ask.dart";
import "package:ownsecret/session/model/session.dart";
import "package:ownsecret/session/store/session.dart";

import "fake/entries.dart";
import "fake/former.dart";
import "fake/harness.dart";
import "fake/steps.dart";
import "fake/transport.dart";

final class Family {
  const Family({
    required this.harness,
    required this.ann,
    required this.bob,
    required this.first,
    required this.second,
    required this.his,
    required this.link,
  });

  static final bank = "Bank".named("Password", "swordfish");

  static final wifi = "Wifi".named("Password", "tuna");

  static final shop = "Shop".named("Password", "salmon");

  static final mail = "Mail".named("Password", "herring");

  static Future<Family> made() async {
    final harness = await Harness.start();
    addTearDown(harness.stop);
    final ann = await FormerAccount.made(harness, "ann@example.org", seed: 21);
    final bob = await FormerAccount.made(harness, "bob@example.org", seed: 22);
    final shared = await ann.keeps("bank", bank);
    await ann.keeps("wifi", wifi);
    await ann.shares("bank", shared, bob, name: "Bank");
    final link = await ann.links("bank", shared);
    final his = await bob.keeps("shop", shop);
    await bob.shares("shop", his, ann, name: "Shop");
    final waiting = await bob.keeps("mail", mail);
    await bob.shares("mail", waiting, ann, name: "Mail", accepted: false);
    await ann.knows([bob]);
    await bob.knows([ann]);
    return Family(
      harness: harness,
      ann: ann,
      bob: bob,
      first: await ann.deviceNamed("First"),
      second: await ann.deviceNamed("Second"),
      his: await bob.deviceNamed("His"),
      link: link,
    );
  }

  final Harness harness;

  final FormerAccount ann;

  final FormerAccount bob;

  final FormerDevice first;

  final FormerDevice second;

  final FormerDevice his;

  final LinkAddress link;

  bool get annHasMoved =>
      ann.held.hasMoved &&
      ann.everythingSealedForIt.every((one) => one.isPresent);

  Future<void> untilRenewed(FormerAccount account, int devices) =>
      Harness.waitUntil(
        () =>
            account.held.devices.values
                .where((one) => one.vouch.isNotEmpty)
                .length ==
            devices,
        "a device never gave its new key",
      );
}

final class Unread {
  const Unread._(this._family, this.device, this._list);

  static Future<Unread> after(Family family) async {
    final Harness(:faults, :world) = family.harness;
    final device = family.first.started();
    await device.untilListed((held) => held.isNotEmpty);
    await device.scope.until<RenewalAsk, RenewalAsking>(renewalAsk);
    faults.unheard.add("Watch");
    world.endWatches();
    final moved = Completer<void>();
    faults.slow["CutOffDevice"] = moved.future;
    await device.givesWords(family.ann.phrase.text);
    await _heard(faults);
    final list = Completer<void>();
    faults.slow["ListEntries"] = list.future;
    moved.complete();
    await device.untilMoved();
    await _heard(faults);
    return Unread._(family, device, list);
  }

  static Future<void> _heard(Faults faults) => Harness.waitUntil(
    () => faults.slow.isEmpty,
    "the call that is held back was never made",
  );

  final Family _family;

  final Device device;

  final Completer<void> _list;

  void goesOn() {
    _family.harness.faults.unheard.clear();
    _list.complete();
  }
}

extension Moving on Device {
  SessionSignedIn get holding => scope.read(session) as SessionSignedIn;

  Future<void> givesWords(String words) async {
    await scope.until<RenewalAsk, RenewalAsking>(renewalAsk);
    renewalWordsTyped(scope, words);
    await scope.until<RenewalAsk, RenewalAsking>(
      renewalAsk,
      where: (held) => held.words == words,
    );
    renewalGiven(scope);
  }

  Future<RenewalAsk> moves(FormerAccount account) async {
    await givesWords(account.phrase.text);
    return scope.until<RenewalAsk, RenewalAsk>(
      renewalAsk,
      where: (held) =>
          held is RenewalHeld || held is RenewalAsking && held.error != null,
      within: const Duration(seconds: 20),
    );
  }

  Future<void> untilMoved() => scope.until<Session, SessionSignedIn>(
    session,
    where: (held) => !held.material.isFormer,
  );

  Future<void> untilReading(Iterable<Object> contents) async {
    await untilListed(
      (held) =>
          held.length == contents.length &&
          contents.every(
            (content) => held.any((entry) => entry.content == content),
          ),
    );
  }
}

extension Hearing on Bytes {
  bool get isPresent =>
      Cipher.isPresentlySealed(this) || Cipher.isPresentlyKept(this);
}
