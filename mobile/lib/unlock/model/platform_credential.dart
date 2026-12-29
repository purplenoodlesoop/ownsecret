import "package:local_auth/local_auth.dart";

abstract interface class PlatformCredential {
  Future<bool> offered();

  Future<bool> ask(String reason);
}

final class LocalPlatformCredential implements PlatformCredential {
  LocalPlatformCredential({LocalAuthentication? auth})
    : _auth = auth ?? LocalAuthentication();

  final LocalAuthentication _auth;

  @override
  Future<bool> offered() => _auth.isDeviceSupported();

  @override
  Future<bool> ask(String reason) =>
      _auth.authenticate(localizedReason: reason, sensitiveTransaction: false);
}

final class NoPlatformCredential implements PlatformCredential {
  const NoPlatformCredential();

  @override
  Future<bool> offered() async => false;

  @override
  Future<bool> ask(String reason) async => true;
}
