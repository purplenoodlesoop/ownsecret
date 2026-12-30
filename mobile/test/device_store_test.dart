import "dart:convert";

import "package:flutter/foundation.dart";
import "package:flutter_test/flutter_test.dart";
import "package:ownsecret/cipher/model/cipher.dart";
import "package:ownsecret/lattice/model/lattice_library.dart";
import "package:ownsecret/session/model/kept.dart";
import "package:ownsecret/session/model/session.dart";

import "fake/kept_bench.dart";

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  const cipher = Cipher(LatticeLibrary());

  KeptBench installed() {
    addTearDown(() {
      debugDefaultTargetPlatformOverride = null;
    });
    return KeptBench.installed(cipher);
  }

  group("what a device keeps", () {
    test("comes back as it was kept, count and all", () async {
      final KeptBench(:storeOf, :aSession) = installed();
      final store = storeOf();
      final kept = await aSession(count: 7);
      await store.keep(kept);
      expect(await store.read(), Kept.read(kept));
    });

    test("is gone after a wipe, and the device holds no account", () async {
      final KeptBench(:platform, :storeOf, :aSession) = installed();
      final store = storeOf();
      await store.keep(await aSession());
      await store.wipe();
      expect(await store.read(), const Kept.read(Session.signedOut()));
      expect(platform.keys, isEmpty);
    });
  });

  group("a sign-up without its answer", () {
    for (final held in const [true, false]) {
      final how = held ? "behind the credential" : "where nothing asks";
      test("comes back as it was begun, $how, and no word with it", () async {
        final KeptBench(:platform, :storeOf, :aSignUp) = installed();
        final store = storeOf(held: held);
        final begun = await aSignUp();
        await store.begin(begun);
        expect(await store.read(), Kept.read(Session.signedOut(begun: begun)));
        final lying = platform.keys.map(platform.valueAt).join();
        expect(lying, isNot(contains(KeptBench.phrase.text)));
        for (final secret in [
          begun.device.signingSeed,
          begun.device.sealingSeed!,
          begun.material.encoded,
        ]) {
          expect(lying, contains(base64Encode(secret.value)));
        }
      });
    }

    test("is held by iOS as a session is", () async {
      final KeptBench(:platform, :storeOf, :aSession, :aSignUp) = installed();
      debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
      await storeOf().begin(await aSignUp());
      final asked = platform.written["ownsecret.begun"];
      await storeOf().keep(await aSession());
      expect(asked, platform.written["ownsecret.kept"]);
    });

    test("is gone once the account is kept, and once it is given up", () async {
      final KeptBench(:platform, :storeOf, :aSession, :aSignUp) = installed();
      final store = storeOf();
      final kept = await aSession();
      await store.begin(await aSignUp());
      await store.keep(kept);
      expect(platform.keys, ["ownsecret.kept"]);
      expect(await store.read(), Kept.read(kept));
      await store.wipe();
      await store.begin(await aSignUp());
      await store.giveUp();
      expect(platform.keys, isEmpty);
    });

    test("that does not read leaves no account", () async {
      final KeptBench(:platform, :storeOf, :aSignUp) = installed();
      final store = storeOf();
      await store.begin(await aSignUp());
      final cut =
          (jsonDecode(platform.valueAt("ownsecret.begun")!)
                as Map<String, Object?>)
            ..["request"] = base64Encode(const [0x0a, 0x7f]);
      platform.hold(
        key: "ownsecret.begun",
        value: jsonEncode(cut),
        options: platform.written["ownsecret.begun"]!,
      );
      expect(await store.read(), const Kept.read(Session.signedOut()));
      expect(platform.keys, isEmpty);
    });
  });

  group("what the platform is asked to hold them behind", () {
    test("on iOS is the biometric as enrolled, or the passcode", () async {
      final KeptBench(:platform, :storeOf, :aSession) = installed();
      debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
      await storeOf().keep(await aSession());
      expect(
        platform.written["ownsecret.kept"]?["accessControlFlags"],
        allOf(contains("biometryCurrentSet"), contains("devicePasscode")),
      );
    });

    test("on iOS is nothing where the phone has neither", () async {
      final KeptBench(:platform, :storeOf, :aSession) = installed();
      debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
      await storeOf(held: false).keep(await aSession());
      expect(
        platform.written["ownsecret.keptUnheld"]?["accessControlFlags"],
        isNull,
      );
      expect(platform.written.containsKey("ownsecret.kept"), isFalse);
    });

    test("on Android is a keystore key the platform holds", () async {
      final KeptBench(:platform, :storeOf, :aSession) = installed();
      debugDefaultTargetPlatformOverride = TargetPlatform.android;
      await storeOf().keep(await aSession());
      final asked = platform.written["ownsecret.kept"];
      expect(asked?["keyCipherAlgorithm"], "AES_GCM_NoPadding");
      expect(asked?["resetOnError"], "false");
    });

    test("on an Android whose store cannot ask for it is the keystore as it "
        "always was", () async {
      final KeptBench(:platform, :storeOf, :aSession) = installed();
      debugDefaultTargetPlatformOverride = TargetPlatform.android;
      final store = storeOf(held: false);
      final kept = await aSession();
      await store.keep(kept);
      final asked = platform.written["ownsecret.keptUnheld"];
      expect(
        asked?["keyCipherAlgorithm"],
        "RSA_ECB_OAEPwithSHA_256andMGF1Padding",
      );
      expect(asked?["resetOnError"], "false");
      expect(await store.read(), Kept.read(kept));
    });
  });

  group("a store that no longer holds what it keeps behind the credential", () {
    test("keeps it again where nothing holds it, so the two names stay what "
        "they say", () async {
      final KeptBench(:platform, :storeOf, :aSession) = installed();
      debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
      final kept = await aSession();
      await storeOf().keep(kept);
      expect(platform.valueAt("ownsecret.kept"), isNotNull);

      expect(await storeOf(held: false).read(), Kept.read(kept));
      expect(platform.valueAt("ownsecret.kept"), isNull);
      expect(platform.valueAt("ownsecret.keptUnheld"), isNotNull);
    });
  });
}
