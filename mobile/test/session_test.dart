import "package:caffeine/caffeine.dart";
import "package:flutter_test/flutter_test.dart";
import "package:ownsecret/cipher/model/cipher.dart";
import "package:ownsecret/lattice/model/lattice_library.dart";
import "package:ownsecret/session/model/kept.dart";
import "package:ownsecret/session/model/reach.dart";
import "package:ownsecret/session/model/session.dart";
import "package:ownsecret/session/store/session.dart";

import "fake/device_store.dart";
import "support_units_session.dart";

void main() {
  const cipher = Cipher(LatticeLibrary());

  group("what a device holds", () {
    test("is read back at launch", () async {
      final held = MemoryDeviceStore();
      final kept = await cipher.aSession();
      await held.keep(kept);
      final scope = held.scoped();
      expect(scope.read(session), const Session.unread());
      await pumpEventQueue();
      expect(scope.read(session), kept);
      scope.dispose();
    });

    test("survives being kept and read again", () async {
      final held = MemoryDeviceStore();
      final scope = held.scoped();
      expect(scope.read(session), const Session.unread());
      await pumpEventQueue();
      expect(scope.read(session), const Session.signedOut());
      sessionKept(scope, await cipher.aSession());
      await pumpEventQueue();
      expect(scope.read(session), isA<SessionSignedIn>());
      expect(scope.read(signedIn), isTrue);
      scope.dispose();
    });

    test("is gone after a wipe", () async {
      final held = MemoryDeviceStore();
      await held.keep(await cipher.aSession());
      final scope = held.scoped();
      expect(scope.read(session), const Session.unread());
      await pumpEventQueue();
      sessionWiped(scope);
      await pumpEventQueue();
      expect(scope.read(session), const Session.signedOut());
      expect(await held.read(), const Kept.read(Session.signedOut()));
      scope.dispose();
    });
  });

  group("changing the account", () {
    test("is blocked until the server has been reached", () {
      final scope = MemoryDeviceStore().scoped();
      expect(scope.read(accountChanges), isA<ChangesBlocked>());
      scope.dispose();
    });

    test("is allowed once it has been", () async {
      final scope = MemoryDeviceStore().scoped();
      expect(scope.read(accountChanges), isA<ChangesBlocked>());
      reachObserved(scope, const Reach.reachable());
      await pumpEventQueue();
      expect(scope.read(accountChanges), const AccountChanges.allowed());
      scope.dispose();
    });

    test("is blocked with the reason when it cannot be", () async {
      final scope = MemoryDeviceStore().scoped();
      expect(scope.read(accountChanges), isA<ChangesBlocked>());
      reachObserved(scope, const Reach.unreachable("No route to the server."));
      await pumpEventQueue();
      expect(
        scope.read(accountChanges),
        const AccountChanges.blocked("No route to the server."),
      );
      scope.dispose();
    });
  });
}
