import "package:caffeine/caffeine.dart";
import "package:fast_immutable_collections/fast_immutable_collections.dart";
import "package:flutter_test/flutter_test.dart";
import "package:ownsecret/entries/model/entry.dart";
import "package:ownsecret/entries/model/write.dart";
import "package:ownsecret/entries/store/entries.dart";
import "package:ownsecret/entries/store/holders.dart";
import "package:ownsecret/entries/store/writes.dart";
import "package:ownsecret/finishing/model/finishing.dart";
import "package:ownsecret/finishing/model/side_by_side.dart";
import "package:ownsecret/finishing/store/finishing.dart";
import "package:ownsecret/session/model/session.dart";
import "package:ownsecret/session/store/session.dart";
import "package:ownsecret/unlock/model/gate.dart";
import "package:ownsecret/unlock/model/unlock.dart";
import "package:ownsecret/unlock/store/gate.dart";
import "package:ownsecret/unlock/store/unlock.dart";

import "fake/credential.dart";
import "fake/entries.dart";
import "fake/harness.dart";
import "fake/steps.dart";

final class _Saver {
  const _Saver(this.harness, this.device, this.credential);

  static const many = 20;

  static Future<_Saver> start({Duration limit = Finishing.limit}) async {
    final harness = await Harness.start();
    addTearDown(harness.stop);
    final credential = AskedCredential();
    final device = harness.device(
      credential: credential,
      elsewhere: {Harness.server.text: harness.lineOfItsOwn},
      also: {finishingLimit.overrideWith(Store<Duration>.accum((_) => limit))},
    );
    final saver = _Saver(harness, device, credential);
    await saver.unlocked();
    await device.scope.signUpWith("ann@example.org");
    entriesSaved(device.scope, saver.named("first"));
    await saver.settled();
    await device.untilListed((held) => held.length == many);
    return saver;
  }

  final Harness harness;

  final Device device;

  final AskedCredential credential;

  Scope get scope => device.scope;

  IList<EntrySave> named(String value) => IList([
    for (final at in Iterable<int>.generate(many))
      (
        entryId: "entry $at".padRight(24, "-"),
        content: "Entry $at".named("Key", value),
      ),
  ]);

  int get written =>
      harness.world.entries.values.where((one) => one.version == 2).length;

  Future<Write> settled() => scope.until<Write, Write>(
    write,
    where: (now) => now is WriteListed || now is WriteFailed,
  );

  Future<void> unlocked() async {
    await Harness.waitUntil(() => credential.waiting > 0, "nothing was asked");
    credential.answer(given: true);
    await scope.until<Unlock, UnlockOpened>(unlock);
  }

  Future<void> halfway() async {
    writeForgotten(scope);
    harness.faults.distance.value = const Duration(milliseconds: 40);
    entriesSaved(scope, named("second"));
    await Harness.waitUntil(() => written > 0, "nothing was written");
    expect(written, lessThan(many));
  }

  void expectSealed() {
    expect(scope.read(session), const Session.unread());
    expect(scope.read(entries), const Entries.reading());
    expect(scope.read(holders), isEmpty);
    expect(scope.read(gate), Gate.waiting);
  }

  Future<void> expectFinished() async {
    await Harness.waitUntil(
      () => scope.read(finishing) is FinishingQuiet,
      "the work never ended",
    );
    expect(written, many);
    expect(scope.read(finishing).lingering, isNull);
    expectSealed();
  }
}

void main() {
  final locks = <String, void Function(_Saver)>{
    "an absence": (saver) => saver.device.resumes.resume(away: Unlock.absence),
    "the button": (saver) => lockAsked(saver.scope),
  };

  group("a list that is being saved as the app locks", () {
    for (final MapEntry(key: how, value: lock) in locks.entries) {
      test("by $how is saved whole, with all else sealed at once", () async {
        final saver = await _Saver.start();
        await saver.halfway();
        lock(saver);
        await pumpEventQueue();
        expect(saver.written, lessThan(_Saver.many));
        saver.expectSealed();
        await saver.expectFinished();
        await saver.unlocked();
        expect(await saver.settled(), const Write.listed(saved: _Saver.many));
        await saver.device.untilListed(
          (held) =>
              held.length == _Saver.many &&
              held.every((entry) => entry.version == 2),
        );
      });
    }

    test("goes on when the app is opened again before it is done", () async {
      final saver = await _Saver.start();
      await saver.halfway();
      lockAsked(saver.scope);
      await saver.unlocked();
      expect(await saver.settled(), const Write.listed(saved: _Saver.many));
      expect(saver.written, _Saver.many);
    });

    test("holds back quitting until it is saved, and asks nothing", () async {
      final saver = await _Saver.start();
      final asked = saver.credential.askings;
      await saver.halfway();
      final gone = saver.device.resumes.exit();
      await pumpEventQueue();
      saver.expectSealed();
      await gone;
      await saver.expectFinished();
      expect(saver.credential.askings, asked);
    });

    test("is given up at the limit when the server does not answer, and the "
        "keys go", () async {
      const limit = Duration(milliseconds: 300);
      final saver = await _Saver.start(limit: limit);
      writeForgotten(saver.scope);
      saver.harness.faults.silent.add("UpdateEntry");
      entriesSaved(saver.scope, saver.named("second"));
      await Harness.waitUntil(
        () => saver.harness.called.contains("UpdateEntry"),
        "nothing was sent",
      );
      lockAsked(saver.scope);
      await pumpEventQueue();
      saver.expectSealed();
      expect(saver.scope.read(finishing).lingering, isNotNull);
      final gone = saver.device.resumes.exit();
      await Harness.waitUntil(
        () => saver.scope.read(finishing).lingering == null,
        "the keys stayed",
        within: limit * 3,
      );
      await gone.timeout(limit * 3);
      final told = await saver.settled() as WriteListed;
      expect(told.saved, 0);
      expect(told.unsaved.length, _Saver.many);
      expect(told.reason, contains("locked"));
      expect(told.reason, isNot(contains("no account")));

      saver.harness.faults.silent.clear();
      await saver.unlocked();
      await saver.device.untilListed((held) => held.length == _Saver.many);
      entriesSaved(saver.scope, saver.named("second"));
      await saver.scope.until<Write, WriteListed>(
        write,
        where: (now) => now.unsaved.isEmpty,
      );
      expect(saver.written, _Saver.many);
    });
  });

  test("nothing holds the keys when nothing is being written", () async {
    final saver = await _Saver.start();
    lockAsked(saver.scope);
    await pumpEventQueue();
    saver.expectSealed();
    expect(saver.scope.read(finishing), const Finishing.quiet());
    await saver.device.resumes.exit();
  });

  test("a list goes side by side, and leaves the server room", () async {
    final saver = await _Saver.start();
    saver.device.inFlight.most.value = 0;
    await saver.halfway();
    await saver.settled();
    expect(saver.device.inFlight.most.value, greaterThan(SideBySide.atOnce));
    expect(
      saver.device.inFlight.most.value,
      lessThanOrEqualTo(SideBySide.atOnce * 2),
    );
  });

  test("an account that is signed out of is said to be gone", () async {
    final saver = await _Saver.start();
    sessionWiped(saver.scope);
    await saver.scope.until<Session, SessionSignedOut>(session);
    entriesSaved(saver.scope, saver.named("second"));
    final told = await saver.scope.until<Write, WriteListed>(
      write,
      where: (now) => now.unsaved.isNotEmpty,
    );
    expect(told.reason, "This device holds no account.");
    expect(saver.written, 0);
  });
}
