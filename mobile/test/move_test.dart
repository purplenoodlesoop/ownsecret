import "package:caffeine/caffeine.dart";
import "package:flutter_test/flutter_test.dart";
import "package:ownsecret/cipher/model/bytes.dart";
import "package:ownsecret/cipher/model/cipher.dart";
import "package:ownsecret/contacts/model/contacts_held.dart";
import "package:ownsecret/contacts/store/contacts.dart";
import "package:ownsecret/devices/model/cut_off.dart";
import "package:ownsecret/devices/store/cut_off.dart";
import "package:ownsecret/entries/model/write.dart";
import "package:ownsecret/entries/store/entries.dart";
import "package:ownsecret/entries/store/writes.dart";
import "package:ownsecret/link/model/link_page.dart";
import "package:ownsecret/renewal/model/renewal_ask.dart";
import "package:ownsecret/renewal/model/standing.dart";
import "package:ownsecret/renewal/store/renewal_ask.dart";
import "package:ownsecret/renewal/store/renewing.dart";
import "package:ownsecret/session/model/session.dart";
import "package:ownsecret/session/store/session.dart";
import "package:ownsecret/share/model/share.dart";
import "package:ownsecret/share/store/shares.dart";

import "fake/entries.dart";
import "fake/exchange_steps.dart";
import "fake/former.dart";
import "fake/harness.dart";
import "fake/linking.dart";
import "fake/steps.dart";
import "support_move.dart";

void main() {
  final hers = [Family.bank, Family.wifi, Family.shop];

  test("the words given on one device move the account, its shares, its links "
      "and its other device", () async {
    final family = await Family.made();
    final Family(:harness, :ann, :bob) = family;
    final first = family.first.started();
    final second = family.second.started();
    final his = family.his.started();
    await first.untilReading(hers);
    await his.untilReading([Family.bank, Family.shop, Family.mail]);
    await family.untilRenewed(ann, 2);
    expect(ann.held.hasMoved, isFalse);

    expect(await first.moves(ann), const RenewalAsk.held());
    expect(family.annHasMoved, isTrue);
    await second.untilMoved();
    expect(second.holding.material, first.holding.material);
    for (final device in [first, second]) {
      expect(device.holding.device.formerSealingSeed, isNull);
      await device.untilReading(hers);
      expect(device.invitations.single.name, "Mail");
      expect(
        device.scope.read(contacts).contacts.knownAs(bob.email),
        isNotNull,
      );
    }
    expect(
      (await harness.opened(family.link) as LinkPageOpened).content,
      Family.bank,
    );

    entrySaved(second.scope, (
      entryId: "bank",
      content: "Bank".named("Password", "changed"),
    ));
    await his.untilListed(
      (held) =>
          held.any((one) => one.content == "Bank".named("Password", "changed")),
    );
    expect(bob.held.hasMoved, isFalse);
  });

  test("when the other side has moved too, what they share gets a key that "
      "was never sealed as before", () async {
    final family = await Family.made();
    final Family(:harness, :ann, :bob) = family;
    final first = family.first.started();
    await family.untilRenewed(ann, 1);
    await first.moves(ann);
    await first.untilReading(hers);
    final before = first.entriesHeld
        .firstWhere((one) => one.entryId == "bank")
        .entryKey;
    expect(before.isFormer, isTrue);

    final his = family.his.started();
    await family.untilRenewed(bob, 1);
    expect(await his.moves(bob), const RenewalAsk.held());
    await first.untilListed(
      (held) =>
          held.any((one) => one.entryId == "bank" && !one.entryKey.isFormer),
    );
    await his.untilListed(
      (held) =>
          held.any((one) => one.entryId == "bank" && !one.entryKey.isFormer),
    );
    final now = harness.world.sharedOf((ann.email, "bank"))[bob.email]!;
    expect(Bytes.of(now.sealedEntryKey).isPresent, isTrue);
    await first.scope.until<ContactsHeld, ContactsRead>(
      contacts,
      where: (held) => held.contacts.knownAs(bob.email)?.fingerprint != null,
    );
    expect(
      (await harness.opened(family.link) as LinkPageOpened).content,
      Family.bank,
    );
  });

  test("somebody an entry was shared with before there were digits, and whose "
      "key nobody has signed, stays and follows", () async {
    final family = await Family.made();
    final Family(:harness, :ann) = family;
    final cat = await FormerAccount.made(harness, "cat@example.org", seed: 23);
    final old = await ann.keeps("old", Family.mail);
    await ann.shares("old", old, cat, name: "Old");
    harness.world.proofs.remove(cat.email);
    final hers = (await cat.deviceNamed("Hers")).started();
    await hers.untilReading([Family.mail]);
    final first = family.first.started();
    await family.untilRenewed(ann, 1);
    expect(await first.moves(ann), const RenewalAsk.held());
    expect(family.annHasMoved, isTrue);
    await hers.untilReading([Family.mail]);

    final changed = "Mail".named("Password", "changed");
    entrySaved(first.scope, (entryId: "old", content: changed));
    await hers.untilReading([changed]);
    await hers.moves(cat);
    for (final device in [first, hers]) {
      await device.untilListed(
        (held) =>
            held.any((one) => one.entryId == "old" && !one.entryKey.isFormer),
      );
    }
    await hers.untilReading([changed]);
    expect(first.scope.read(contacts).contacts.knownAs(cat.email), isNull);
  });

  group("an interruption", () {
    test("before a device's new key arrives leaves it to the next try, with "
        "the same key", () async {
      final family = await Family.made();
      family.harness.faults.unheard.add("RenewDevice");
      final first = family.first.started();
      await first.scope.until<Session, SessionSignedIn>(
        session,
        where: (held) => held.device.sealingSeed != null,
      );
      final made = first.holding.device.sealingKey;
      await first.dispose();
      expect(family.ann.held.devices.values.first.vouch, isEmpty);
      family.harness.faults.unheard.clear();
      final again = family.first.started();
      await family.untilRenewed(family.ann, 1);
      expect(again.holding.device.sealingKey, made);
      expect(Bytes.of(family.ann.held.devices.values.first.renewedKey), made);
    });

    test("before the account is written changes nothing", () async {
      final family = await Family.made();
      final Family(:harness, :ann) = family;
      final first = family.first.started();
      await family.untilRenewed(ann, 1);
      final before = ann.everythingSealedForIt.toList();
      harness.faults.unheard.add("CutOffDevice");
      expect(await first.moves(ann), isA<RenewalAsking>());
      expect(ann.held.hasMoved, isFalse);
      expect(ann.everythingSealedForIt.toList(), before);
      expect(first.holding.material.isFormer, isTrue);
      harness.faults.unheard.clear();
      expect(await first.moves(ann), const RenewalAsk.held());
      expect(family.annHasMoved, isTrue);
      await first.untilReading(hers);
    });

    test("that loses the answer ends in the same account", () async {
      final family = await Family.made();
      final Family(:harness, :ann) = family;
      final first = family.first.started();
      await family.untilRenewed(ann, 1);
      harness.faults.unanswered.add("CutOffDevice");
      expect(await first.moves(ann), const RenewalAsk.held());
      expect(family.annHasMoved, isTrue);
      await first.untilReading(hers);
    });

    test(
      "that ends the app before it keeps what it wrote loses nothing",
      () async {
        final family = await Family.made();
        final Family(:harness, :ann) = family;
        final first = family.first.started();
        await family.untilRenewed(ann, 1);
        final kept = first.holding;
        expect(kept.device.formerSealingSeed, isNotNull);
        await first.moves(ann);
        await first.dispose();
        await family.first.store.keep(kept);
        final again = family.first.started();
        await again.untilMoved();
        await again.untilReading(hers);
        expect(harness.world.byEmail(ann.email)!.hasMoved, isTrue);
      },
    );

    test("by another device that moves at the same moment leaves one "
        "account", () async {
      final family = await Family.made();
      final Family(:ann) = family;
      final first = family.first.started();
      final second = family.second.started();
      await family.untilRenewed(ann, 2);
      final said = await Future.wait([first.moves(ann), second.moves(ann)]);
      expect(said, everyElement(const RenewalAsk.held()));
      expect(second.holding.material, first.holding.material);
      await first.untilReading(hers);
      await second.untilReading(hers);
    });

    test("by an entry that is saved meanwhile loses neither", () async {
      final family = await Family.made();
      final Family(:ann) = family;
      final first = family.first.started();
      final second = family.second.started();
      await family.untilRenewed(ann, 2);
      await second.untilReading(hers);
      final moving = first.moves(ann);
      final car = "Car".named("Code", "1234");
      entrySaved(second.scope, (entryId: "car", content: car));
      expect(await moving, const RenewalAsk.held());
      await second.untilMoved();
      await first.untilListed((held) => held.length >= 3);
      if (!ann.world.entries.containsKey((ann.email, "car"))) {
        entrySaved(second.scope, (entryId: "car", content: car));
      }
      await first.untilReading([...hers, car]);
      await second.untilReading([...hers, car]);
      expect(family.annHasMoved, isTrue);
    });
  });

  group("a device that was away as the account moved", () {
    test("shows what it had, and is given the new keys by another", () async {
      final family = await Family.made();
      final Family(:harness, :ann) = family;
      harness.world.former.value = true;
      final earlier = family.second.started();
      await earlier.untilReading(hers);
      await earlier.dispose();
      harness.world.former.value = false;

      final first = family.first.started();
      await family.untilRenewed(ann, 1);
      await first.moves(ann);
      final late = ann.held.devices[family.second.session.account.deviceId]!;
      expect(late.sealedKeyMaterial, isEmpty);

      harness.faults.unheard.add("WelcomeDevice");
      final second = family.second.started();
      await Harness.waitUntil(
        () => ann.held.devices[late.id]!.vouch.isNotEmpty,
        "it never gave its key",
      );
      await second.untilReading(hers);
      await second.scope.until<Standing, Standing>(
        renewing,
        where: (held) => held == Standing.behind,
      );
      await second.scope.until<RenewalAsk, RenewalHeld>(renewalAsk);
      expect(second.holding.material.isFormer, isTrue);
      harness.faults.unheard.clear();
      harness.world.tellDevices(ann.held);
      await second.untilMoved();
      await second.untilReading(hers);
      expect(second.holding.material, first.holding.material);
      expect(second.scope.read(renewing), Standing.current);
      expect(family.annHasMoved, isTrue);
    });

    test("writes nothing that others could not open", () async {
      final family = await Family.made();
      final Family(:harness, :ann) = family;
      final first = family.first.started();
      await family.untilRenewed(ann, 1);
      await first.moves(ann);
      harness.faults.unheard.add("WelcomeDevice");
      final second = family.second.started();
      await Harness.waitUntil(
        () => ann.held.devices.values.every((one) => one.vouch.isNotEmpty),
        "it never gave its key",
      );
      entrySaved(second.scope, (entryId: "late", content: Family.mail));
      await second.scope.until<Write, WriteFailed>(write);
      expect(ann.world.entries.containsKey((ann.email, "late")), isFalse);
    });

    test("is not let back in once another was cut off", () async {
      final family = await Family.made();
      final Family(:ann) = family;
      final third = await ann.deviceNamed("Third");
      final first = family.first.started();
      await family.untilRenewed(ann, 1);
      await first.moves(ann);
      first.scope.cutOffWith(
        family.second.session.account.deviceId,
        ann.phrase.text,
      );
      await Harness.waitUntil(
        () => ann.held.devices.length == 2,
        "the device was never cut off",
      );
      expect(first.holding.material.formerSeed, isNull);
      final late = third.started();
      await Harness.waitUntil(
        () =>
            ann.held.devices[third.session.account.deviceId]!.vouch.isNotEmpty,
        "it never gave its key",
      );
      await Future<void>.delayed(const Duration(milliseconds: 200));
      expect(late.holding.material.isFormer, isTrue);
      expect(
        ann.held.devices[third.session.account.deviceId]!.sealedKeyMaterial,
        isEmpty,
      );
    });
  });

  test("a cut-off moves the account, and gives everybody a key that the "
      "device cut off does not know", () async {
    final family = await Family.made();
    final Family(:harness, :ann, :bob) = family;
    final first = family.first.started();
    await family.untilRenewed(ann, 1);
    await first.untilReading(hers);
    final known = first.entriesHeld
        .firstWhere((one) => one.entryId == "bank")
        .entryKey;
    first.scope.cutOffWith(
      family.second.session.account.deviceId,
      ann.phrase.text,
    );
    await first.untilMoved();
    await first.scope.until<CutOff, CutOffNone>(cutOff);
    expect(family.annHasMoved, isTrue);
    expect(
      Bytes.of(
        harness.world.sharedOf((ann.email, "bank"))[bob.email]!.sealedEntryKey,
      ).isPresent,
      isFalse,
    );
    await first.untilReading(hers);
    expect(
      first.entriesHeld.firstWhere((one) => one.entryId == "bank").entryKey.key,
      isNot(known.key),
    );

    final his = family.his.started();
    await family.untilRenewed(bob, 1);
    await his.moves(bob);
    await his.untilReading([Family.bank, Family.shop, Family.mail]);
  });

  group("coming back with the words", () {
    test("moves the account before the device is signed in", () async {
      final family = await Family.made();
      final fresh = family.harness.device(name: "Fresh", seed: 5);
      await fresh.scope.recoveredWith(family.ann.phrase);
      expect(fresh.holding.material.isFormer, isFalse);
      expect(family.annHasMoved, isTrue);
      await fresh.untilReading(hers);
    });

    test("signs nobody in when the move does not go through", () async {
      final family = await Family.made();
      family.harness.faults.unheard.add("CutOffDevice");
      final fresh = family.harness.device(name: "Fresh", seed: 5);
      await expectLater(
        fresh.scope.recoveredWith(family.ann.phrase),
        throwsStateError,
      );
      expect(fresh.scope.read(session), const Session.signedOut());
      expect(family.ann.held.hasMoved, isFalse);
    });

    test("takes an account that has moved for no other", () async {
      final family = await Family.made();
      final Family(:harness, :ann) = family;
      final former = [...ann.held.recoverySealed];
      final first = family.first.started();
      await family.untilRenewed(ann, 1);
      await first.moves(ann);
      final moved = first.holding.material;
      harness.world.rekey(ann.held, recoverySealed: former);
      final fresh = harness.device(name: "Fresh", seed: 5);
      await expectLater(
        fresh.scope.recoveredWith(ann.phrase),
        throwsStateError,
      );
      expect(fresh.scope.read(session), const Session.signedOut());
      expect(first.holding.material, moved);
    });
  });

  group("a server that goes back", () {
    test("hands a device that has moved no former keys", () async {
      final family = await Family.made();
      final Family(:ann) = family;
      final former = [...ann.held.devices.values.first.sealedKeyMaterial];
      final first = family.first.started();
      await family.untilRenewed(ann, 1);
      await first.moves(ann);
      final id = first.holding.account.deviceId;
      final moved = first.holding.material;
      ann.held.devices[id] = ann.held.devices[id]!.changed(
        sealedKeyMaterial: former,
      );
      entriesReread(first.scope);
      await Future<void>.delayed(const Duration(milliseconds: 200));
      expect(first.holding.material, moved);
    });

    test("shows somebody remembered with their former key in vain", () async {
      final family = await Family.made();
      final Family(:harness, :ann, :bob) = family;
      final formerly = bob.held;
      final first = family.first.started();
      final his = family.his.started();
      await family.untilRenewed(ann, 1);
      await family.untilRenewed(bob, 1);
      final formerProof = harness.world.proofs[bob.email]!;
      await his.moves(bob);
      await first.moves(ann);
      await first.scope.until<ContactsHeld, ContactsRead>(
        contacts,
        where: (held) => held.contacts.knownAs(bob.email)?.fingerprint != null,
      );
      final shared = harness.world.sharedOf((ann.email, "bank"));
      final sealed = shared[bob.email]!.sealedEntryKey;
      harness.world.accounts[bob.email] = formerly;
      harness.world.proofs[bob.email] = formerProof;
      inviteAsked(first.scope, (entryId: "wifi", email: bob.email));
      final said = await first.scope.until<Invite, Invite>(
        invite,
        where: (held) => held is InviteFailed || held is InviteKeyChanged,
      );
      expect(said, isNot(const Invite.idle()));
      expect(harness.world.sharedOf((ann.email, "wifi")), isEmpty);
      entrySaved(first.scope, (entryId: "bank", content: Family.wifi));
      await first.untilListed(
        (held) => held.any(
          (one) => one.entryId == "bank" && one.content == Family.wifi,
        ),
      );
      expect(shared[bob.email]!.sealedEntryKey, sealed);
    });
  });

  test("a server from before is asked for nothing new, and the account stays "
      "as it is", () async {
    final family = await Family.made();
    family.harness.world.former.value = true;
    final first = family.first.started();
    await first.untilReading(hers);
    await first.scope.until<RenewalAsk, RenewalHeld>(renewalAsk);
    final saved = await first.saved("New".named("k", "v"), 77);
    await first.untilListed((held) => held.any((one) => one.entryId == saved));
    expect(family.harness.called, isNot(contains("RenewDevice")));
    expect(first.holding.device.sealingSeed, isNull);
    expect(family.ann.held.hasMoved, isFalse);
  });

  test("somebody who has not moved is not invited by somebody who "
      "has", () async {
    final family = await Family.made();
    final Family(:harness, :ann, :bob) = family;
    final first = family.first.started();
    await family.untilRenewed(ann, 1);
    await first.moves(ann);
    inviteAsked(first.scope, (entryId: "wifi", email: bob.email));
    expect(
      await first.scope.until<Invite, InviteFailed>(invite),
      const Invite.failed(NotMoved.reason),
    );
    expect(harness.world.sharedOf((ann.email, "wifi")), isEmpty);
  });
}
