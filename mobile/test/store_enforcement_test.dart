import "package:flutter/services.dart";
import "package:flutter_test/flutter_test.dart";
import "package:ownsecret/session/model/store_enforcement.dart";
import "package:ownsecret/unlock/model/platform_credential.dart";

final class _Offering implements PlatformCredential {
  const _Offering({required this.has});

  final bool has;

  @override
  Future<bool> offered() async => has;

  @override
  Future<bool> ask(String reason) async => true;
}

final class _Unasked implements PlatformCredential {
  const _Unasked();

  @override
  Future<bool> offered() async => throw MissingPluginException();

  @override
  Future<bool> ask(String reason) async => throw MissingPluginException();
}

void main() {
  StoreEnforcement enforcementOf({
    PlatformCredential credential = const _Offering(has: true),
    DevicePlatform on = DevicePlatform.ios,
    int? sdk,
  }) => PlatformStoreEnforcement(
    credential: credential,
    release: FixedDeviceRelease(on, sdk: sdk),
  );

  group("the platform's own store does the refusing", () {
    test("on an iPhone, whose keychain item carries its own access "
        "control", () async {
      expect(await enforcementOf().enforced(), isTrue);
    });

    test("on Android 11, where a keystore key that wants the credential "
        "can name the passcode among what gives it", () async {
      expect(
        await enforcementOf(on: DevicePlatform.android, sdk: 30).enforced(),
        isTrue,
      );
    });
  });

  group("the platform's own store does not", () {
    test("on an Android before 11, whose keystore key could be answered "
        "by a biometric and nothing else", () async {
      for (final sdk in const [29, 27]) {
        expect(
          await enforcementOf(on: DevicePlatform.android, sdk: sdk).enforced(),
          isFalse,
          reason: "$sdk",
        );
      }
    });

    test("on an Android that will not say which release it is", () async {
      expect(
        await enforcementOf(on: DevicePlatform.android).enforced(),
        isFalse,
      );
    });

    test("on the desktops, whose stores hold what they keep only as well "
        "as the session the machine is already in", () async {
      expect(
        await enforcementOf(on: DevicePlatform.desktop).enforced(),
        isFalse,
      );
    });

    test("where the device has no credential to hold them behind", () async {
      expect(
        await enforcementOf(credential: const _Offering(has: false)).enforced(),
        isFalse,
      );
    });

    test("where the platform has no asking of its own at all", () async {
      expect(
        await enforcementOf(credential: const _Unasked()).enforced(),
        isFalse,
      );
    });
  });
}
