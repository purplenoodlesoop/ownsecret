import "package:caffeine/caffeine.dart";
import "package:flutter_test/flutter_test.dart";
import "package:local_auth_platform_interface/local_auth_platform_interface.dart";
import "package:ownsecret/unlock/model/platform_credential.dart";
import "package:ownsecret/unlock/model/unlock.dart";
import "package:ownsecret/unlock/store/unlock.dart";

import "fake/foregrounds.dart";
import "support_units_unlock.dart";

final class _RecordingAuth extends LocalAuthPlatform {
  final _options = <AuthenticationOptions>[];

  AuthenticationOptions? get asked => _options.lastOrNull;

  @override
  Future<bool> isDeviceSupported() async => true;

  @override
  Future<bool> authenticate({
    required String localizedReason,
    required Iterable<AuthMessages> authMessages,
    AuthenticationOptions options = const AuthenticationOptions(),
  }) async {
    _options.add(options);
    return true;
  }
}

void main() {
  group("a cold launch", () {
    test("asks for the platform credential where there is one", () async {
      final credential = CountingCredential(has: true, answer: true);
      final scope = credential.scopeOn(TestForegrounds());
      expect(scope.read(unlock), const Unlock.locked());
      await pumpEventQueue();
      expect(scope.read(unlock), const Unlock.opened());
      expect(credential.asked, 1);
      scope.dispose();
    });

    test("opens without asking where the platform has none", () async {
      final credential = CountingCredential(has: false, answer: true);
      final scope = credential.scopeOn(TestForegrounds());
      expect(scope.read(unlock), const Unlock.locked());
      await pumpEventQueue();
      expect(scope.read(unlock), const Unlock.opened());
      expect(credential.asked, 0);
      scope.dispose();
    });

    test("shows nothing when the credential is refused", () async {
      final credential = CountingCredential(has: true, answer: false);
      final scope = credential.scopeOn(TestForegrounds());
      expect(scope.read(unlock), const Unlock.locked());
      await pumpEventQueue();
      expect(scope.read(unlock), const Unlock.refused());
      scope.dispose();
    });

    test("opens where the platform has no such credential at all", () async {
      final scope = const AbsentCredential().scopeOn(TestForegrounds());
      expect(scope.read(unlock), const Unlock.locked());
      await pumpEventQueue();
      expect(scope.read(unlock), const Unlock.opened());
      scope.dispose();
    });

    test("does not ask again once it is open", () async {
      final credential = CountingCredential(has: true, answer: true);
      final scope = credential.scopeOn(TestForegrounds());
      expect(scope.read(unlock), const Unlock.locked());
      await pumpEventQueue();
      unlockAsked(scope);
      await pumpEventQueue();
      expect(credential.asked, 1);
      expect(scope.read(unlock), const Unlock.opened());
      scope.dispose();
    });
  });

  group("what the platform is asked for", () {
    test("leaves nothing to press once the credential is accepted", () async {
      final auth = _RecordingAuth();
      LocalAuthPlatform.instance = auth;
      expect(await LocalPlatformCredential().ask("Unlock OwnSecret"), isTrue);
      expect(auth.asked?.sensitiveTransaction, isFalse);
    });
  });
}
