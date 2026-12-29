import "dart:convert";

import "package:flutter/foundation.dart";
import "package:flutter/services.dart";
import "package:flutter_test/flutter_test.dart";
import "package:ownsecret/cipher/model/cipher.dart";
import "package:ownsecret/lattice/model/lattice_library.dart";
import "package:ownsecret/session/model/kept.dart";
import "package:ownsecret/session/model/secure_device_store.dart";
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

  group("a device signed in before the platform was asked to hold them", () {
    test("stays signed in, and is kept again behind the credential", () async {
      final KeptBench(:platform, :storeOf, :asKeptBefore, :holdAsBefore) =
          installed();
      debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
      holdAsBefore(await asKeptBefore());
      final read = await storeOf().read();
      expect(read, isA<KeptRead>());
      expect((read as KeptRead).held, isA<SessionSignedIn>());
      expect(
        platform.written["ownsecret.kept"]?["accessControlFlags"],
        contains("biometryCurrentSet"),
      );
      expect(platform.valueAt("ownsecret.account"), isNull);
    });

    test("is read once and read the same way again", () async {
      final KeptBench(:storeOf, :asKeptBefore, :holdAsBefore) = installed();
      holdAsBefore(await asKeptBefore());
      final store = storeOf();
      final once = await store.read();
      expect(await store.read(), once);
    });
  });

  group("a device signed in before a device was known by its signature", () {
    test("holds nothing that proves it, so it wipes itself", () async {
      final KeptBench(:platform, :storeOf, :asKeptBefore, :holdAsBefore) =
          installed();
      final before = await asKeptBefore();
      before.remove("ownsecret.deviceSigningSeed");
      holdAsBefore(before);
      platform.hold(
        key: "ownsecret.vaultKey",
        value: base64Encode(cipher.mintKey().value),
        options: SecureDeviceStore.unheldApple.params,
      );
      expect(await storeOf().read(), const Kept.read(Session.signedOut()));
      expect(platform.keys, isEmpty);
    });
  });

  group("a store that will not hand over what it keeps", () {
    test("leaves the device holding no account where it never will", () async {
      final KeptBench(:platform, :storeOf, :aSession) = installed();
      final store = storeOf();
      final kept = await aSession();
      await store.keep(kept);
      platform.throwing.value = PlatformException(
        code: "Exception encountered",
        message: "android.security.keystore.KeyPermanentlyInvalidatedException",
      );
      expect(await store.read(), const Kept.read(Session.signedOut()));
      platform.throwing.value = null;
      expect(await store.read(), const Kept.read(Session.signedOut()));
    });

    test("leaves what the device holds where it was where it merely "
        "refused", () async {
      final KeptBench(:platform, :storeOf, :aSession) = installed();
      final store = storeOf();
      final kept = await aSession();
      await store.keep(kept);
      platform.throwing.value = PlatformException(
        code: "-25293",
        message: "User authentication failed.",
      );
      expect(await store.read(), const Kept.refused());
      platform.throwing.value = null;
      expect(await store.read(), Kept.read(kept));
    });
  });
}
