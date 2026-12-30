import "package:flutter_test/flutter_test.dart";
import "package:ownsecret/cipher/model/cipher.dart";
import "package:ownsecret/lattice/model/lattice_library.dart";
import "package:ownsecret/session/model/device_store.dart";
import "package:ownsecret/session/model/kept.dart";
import "package:ownsecret/session/model/readiness.dart";
import "package:ownsecret/session/model/session.dart";
import "package:ownsecret/session/store/session.dart";
import "package:ownsecret/signup/model/new_account.dart";
import "package:ownsecret/unlock/model/unlock.dart";
import "package:ownsecret/unlock/store/unlock.dart";

import "fake/credential.dart";
import "fake/device_store.dart";
import "fake/foregrounds.dart";
import "support_units_session.dart";

void main() {
  const cipher = Cipher(LatticeLibrary());

  group("the key a device holds", () {
    test("waits in the platform's own store for the credential", () async {
      final held = MemoryDeviceStore();
      final kept = await cipher.aSession();
      await held.keep(kept);
      final credential = AskedCredential();
      final scope = held.scoped(credential: credential);
      expect(scope.read(session), const Session.unread());
      await pumpEventQueue();
      expect(credential.waiting, 1);
      expect(scope.read(session), const Session.unread());
      credential.answer(given: true);
      await pumpEventQueue();
      expect(scope.read(session), kept);
      scope.dispose();
    });

    test("is never handed out when the credential is refused", () async {
      final held = MemoryDeviceStore();
      await held.keep(await cipher.aSession());
      final credential = AskedCredential();
      final scope = held.scoped(credential: credential);
      expect(scope.read(session), const Session.unread());
      await pumpEventQueue();
      credential.answer(given: false);
      await pumpEventQueue();
      expect(scope.read(session), const Session.unread());
      scope.dispose();
    });

    test("stays in the store when the store itself refuses", () async {
      final credential = AskedCredential();
      final scope = RefusedDeviceStore().scoped(credential: credential);
      expect(scope.read(session), const Session.unread());
      await pumpEventQueue();
      credential.answer(given: true);
      await pumpEventQueue();
      expect(scope.read(unlock), const Unlock.refused());
      expect(scope.read(session), const Session.unread());
      scope.dispose();
    });

    test("is let go of when the app has been away a minute", () async {
      final held = MemoryDeviceStore();
      final kept = await cipher.aSession();
      await held.keep(kept);
      final credential = AskedCredential();
      final screen = TestForegrounds();
      final scope = held.scoped(credential: credential, screen: screen);
      expect(scope.read(session), const Session.unread());
      await pumpEventQueue();
      credential.answer(given: true);
      await pumpEventQueue();
      expect(scope.read(session), kept);
      screen.resume(away: Unlock.absence);
      await pumpEventQueue();
      expect(scope.read(session), const Session.unread());
      expect(credential.waiting, 1);
      credential.answer(given: true);
      await pumpEventQueue();
      expect(scope.read(session), kept);
      scope.dispose();
    });

    test("is held on to when it was away less than that", () async {
      final held = MemoryDeviceStore();
      final kept = await cipher.aSession();
      await held.keep(kept);
      final credential = AskedCredential();
      final screen = TestForegrounds();
      final scope = held.scoped(credential: credential, screen: screen);
      expect(scope.read(session), const Session.unread());
      await pumpEventQueue();
      credential.answer(given: true);
      await pumpEventQueue();
      screen.resume(away: Unlock.absence - const Duration(seconds: 1));
      await pumpEventQueue();
      expect(scope.read(session), kept);
      expect(credential.waiting, 0);
      scope.dispose();
    });
  });
}

final class RefusedDeviceStore implements DeviceStore {
  @override
  bool get forgettable => false;

  @override
  Future<Kept> read() async => const Kept.refused();

  @override
  Future<void> keep(SessionSignedIn session) async {}

  @override
  Future<void> begin(NewAccount account) async {}

  @override
  Future<void> giveUp() async {}

  @override
  Future<void> wipe() async {}

  @override
  Future<bool> holdsAnother(String deviceId) async => false;

  @override
  Future<Readiness> ready(String named) async => const Readiness.ready();
}
