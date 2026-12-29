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
