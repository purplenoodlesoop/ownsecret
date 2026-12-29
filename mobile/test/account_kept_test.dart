import "package:caffeine/caffeine.dart";
import "package:flutter_test/flutter_test.dart";
import "package:ownsecret/cipher/model/bytes.dart";
import "package:ownsecret/devices/store/leaving.dart";
import "package:ownsecret/session/model/passkey_device_store.dart";
import "package:ownsecret/session/model/reach.dart";
import "package:ownsecret/session/model/session.dart";
import "package:ownsecret/session/store/session.dart";
import "package:ownsecret/signin/store/recovery.dart";

import "fake/entries.dart";
import "fake/harness.dart";
import "fake/passkeys.dart";
import "fake/signed_in.dart";
import "fake/steps.dart";
import "support_flows_harness.dart";

void main() {
  group("an account stays on a device the server turns away", () {
    for (final former in const [false, true]) {
      final server = former ? "an older server" : "the server";

      test("when a clock is six minutes wrong at $server", () async {
        final (harness, ann) = await HarnessFlows.withAnn();
        final phone = ann.device;
        await phone.saved("Mail".named(), 3);
        harness.world
          ..former.value = former
          ..ahead.value = const Duration(minutes: 6)
          ..endWatches();
        await phone.scope.until<Reach, ReachUnrecognised>(reach);
        expect(phone.scope.read(session), isA<SessionSignedIn>());
        expect(phone.entriesHeld.length, 1);
        expect(phone.scope.read(accountChanges), isA<ChangesBlocked>());

        harness.world.ahead.value = Duration.zero;
        await phone.scope.until<Reach, ReachReachable>(reach);
      });

      test("when $server came up empty", () async {
        final (harness, ann) = await HarnessFlows.withAnn();
        final phone = ann.device;
        final held = {...harness.world.accounts};
        harness.world
          ..former.value = former
          ..endWatches()
          ..accounts.clear();
        await phone.scope.until<Reach, ReachUnrecognised>(reach);
        expect(phone.scope.read(session), isA<SessionSignedIn>());

        harness.world.accounts.addAll(held);
        await phone.scope.until<Reach, ReachReachable>(reach);
      });
    }

    test("and leaves it when its user says so", () async {
      final (harness, ann) = await HarnessFlows.withAnn();
      final phone = ann.device;
      harness.world
        ..endWatches()
        ..accounts.clear();
      await phone.scope.until<Reach, ReachUnrecognised>(reach);
      sessionWiped(phone.scope);
      await phone.scope.until<Session, SessionSignedOut>(session);
    });
  });

  test("a second tab takes up the account the first one brought back, and "
      "erases nothing", () async {
    final harness = await HarnessFlows.started();
    final shelf = MemoryShelf();
    final kept = PasskeyDeviceStore(
      cipher: Harness.cipher,
      passkeys: FakePasskeys(Harness.cipher),
      shelf: shelf,
    );
    final first = harness.device(name: "The first tab", store: kept);
    final phrase = await first.scope.signUpWith("ann@example.org");
    await first.saved("Mail".named(), 3);
    final second = harness.device(name: "The second tab", store: kept);
    await second.scope.until<Session, SessionSignedIn>(session);
    await second.scope.until<Reach, ReachReachable>(reach);
    final before = second.signedIn.account.deviceId;

    harness.world.hangUp();
    signedOut(first.scope);
    await first.scope.until<Session, SessionSignedOut>(session);
    recoveryServerTyped(first.scope, Harness.server.text);
    recoveryWordsTyped(first.scope, phrase.text);
    recoverySubmitted(first.scope);
    await first.scope.until<Session, SessionSignedIn>(session);
    harness.world.comeBack();

    await second.scope.until<Session, SessionSignedIn>(
      session,
      where: (held) => held.account.deviceId != before,
    );
    expect(second.signedIn.account, first.signedIn.account);
    expect(shelf.held.value, contains(first.signedIn.account.deviceId));
    expect(
      harness.world.removed,
      isNot(contains(Bytes(second.signedIn.device.signingKey.value))),
    );
  });
}
