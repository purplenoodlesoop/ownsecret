import "dart:io";

import "package:flutter_test/flutter_test.dart";
import "package:ownsecret/entries/widget/clipboard.dart";
import "package:ownsecret/session/model/secure_device_store.dart";

void main() {
  String read(String path) => File(path).readAsStringSync();

  group("android", () {
    test("hosts Flutter in a FragmentActivity", () {
      expect(
        read(
          "android/app/src/main/kotlin/com/example/ownsecret/MainActivity.kt",
        ),
        contains("FlutterFragmentActivity()"),
      );
    });

    test("marks what it copies as sensitive", () {
      final activity = read(
        "android/app/src/main/kotlin/com/example/ownsecret/MainActivity.kt",
      );
      expect(activity, contains(SensitiveClipboard.platform.channel.name));
      expect(activity, contains(SensitiveClipboard.copyMethod));
      expect(activity, contains("android.content.extra.IS_SENSITIVE"));
    });

    test("keeps the name the app on a phone is updated under", () {
      expect(
        read("android/app/build.gradle.kts"),
        contains('applicationId = "com.example.ownsecret"'),
      );
    });

    test("asks for the biometric permission", () {
      expect(
        read("android/app/src/main/AndroidManifest.xml"),
        contains('android:name="android.permission.USE_BIOMETRIC"'),
      );
    });

    test("keeps what it holds out of the phone's backups", () {
      final manifest = read("android/app/src/main/AndroidManifest.xml");
      expect(manifest, contains('android:allowBackup="false"'));
      expect(manifest, contains('android:dataExtractionRules="@xml/backups"'));
      final rules = read("android/app/src/main/res/xml/backups.xml");
      expect(rules, contains("<cloud-backup>"));
      expect(rules, contains("<device-transfer>"));
    });

    test("keeps its window out of the platform's own capture", () {
      expect(
        read(
          "android/app/src/main/kotlin/com/example/ownsecret/MainActivity.kt",
        ),
        contains("WindowManager.LayoutParams.FLAG_SECURE"),
      );
    });

    test("themes the window with AppCompat", () {
      final styles = read("android/app/src/main/res/values/styles.xml");
      expect(styles, contains('name="LaunchTheme" parent="Theme.AppCompat'));
      expect(styles, contains('name="NormalTheme" parent="Theme.AppCompat'));
    });
  });

  group("ios", () {
    test("says why it asks for the camera", () {
      expect(
        read("ios/Runner/Info.plist"),
        contains("<key>NSCameraUsageDescription</key>"),
      );
    });

    test("says why it asks for the photo library", () {
      expect(
        read("ios/Runner/Info.plist"),
        contains("<key>NSPhotoLibraryUsageDescription</key>"),
      );
    });

    test("is the app its owner's account knows, and tracks nobody", () {
      final project = read("ios/Runner.xcodeproj/project.pbxproj");
      expect(project, isNot(contains("com.example")));
      expect(project, isNot(contains("DEVELOPMENT_TEAM")));
      expect(
        "PRODUCT_BUNDLE_IDENTIFIER = codes.yakov.ownsecret;"
            .allMatches(project)
            .length,
        3,
      );
      expect(project, contains("PrivacyInfo.xcprivacy in Resources"));
      expect(
        read("ios/Runner/PrivacyInfo.xcprivacy"),
        matches(RegExp(r"<key>NSPrivacyTracking</key>\s*<false/>")),
      );
    });

    test("says why it asks for Face ID", () {
      expect(
        read("ios/Runner/Info.plist"),
        contains("<key>NSFaceIDUsageDescription</key>"),
      );
    });

    test("keeps the account's keys out of the provider's reach", () {
      const mac = r"$(OWNSECRET_BUNDLE)";
      for (final (runs, fills, bundle) in const [
        (
          "ios/Runner/Runner.entitlements",
          "ios/Fill/Fill.entitlements",
          "codes.yakov.ownsecret",
        ),
        (
          "macos/Runner/Signed.entitlements",
          "macos/Fill/Signed.entitlements",
          mac,
        ),
        (
          "macos/Runner/Signed.entitlements",
          "macos/Browser/Signed.entitlements",
          mac,
        ),
      ]) {
        final provider = "\$(AppIdentifierPrefix)$bundle.fill";
        final app = "<string>\$(AppIdentifierPrefix)$bundle</string>";
        expect(read(runs).indexOf(app), greaterThan(0), reason: runs);
        expect(
          read(runs).indexOf(provider),
          greaterThan(read(runs).indexOf(app)),
          reason: "$runs: what is kept without a group goes to the first",
        );
        expect(read(fills), contains(provider));
        expect(read(fills), isNot(contains(app)));
      }
    });

    test("covers its windows before the system pictures them", () {
      final delegate = read("ios/Runner/AppDelegate.swift");
      expect(delegate, contains("UIScene.didEnterBackgroundNotification"));
      expect(delegate, contains("UIScene.willEnterForegroundNotification"));
      expect(delegate, contains("cover.watch()"));
    });
  });

  group("macos", () {
    test("lets the sandboxed app out to its server", () {
      for (final entitlements in const [
        "macos/Runner/DebugProfile.entitlements",
        "macos/Runner/Release.entitlements",
      ]) {
        expect(
          read(entitlements),
          contains("<key>com.apple.security.network.client</key>"),
          reason: entitlements,
        );
      }
    });
  });

  group("the platform's own store", () {
    test("is asked for keys that stay on the device they were written on", () {
      expect(SecureDeviceStore.accessibility.name, endsWith("_this_device"));
    });
  });

  test("Android and the Mac take updates of the same two keys", () {
    final pinned = RegExp("[0-9a-f]{64}");
    final android = read("android/app/src/main/AndroidManifest.xml");
    final mac = read("macos/Runner/Info.plist");
    final key = pinned.stringMatch(
      android.substring(android.indexOf('android:name="molt.key"')),
    );
    expect(key, isNotNull);
    expect(
      pinned.stringMatch(mac.substring(mac.indexOf("<key>MoltKey</key>"))),
      key,
    );
    expect(
      read("macos/Runner.xcodeproj/project.pbxproj"),
      contains("dart run molt:embed"),
    );
  });
}
