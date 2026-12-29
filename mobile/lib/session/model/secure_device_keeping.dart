part of "secure_device_store.dart";

extension on SecureDeviceStore {
  Future<Session> _keptAgain(Session held, _AsAsked asked) async {
    if (held is SessionSignedIn) {
      await _kept(held, asked);
    }
    return held;
  }

  Future<Session> _forgotten(_AsAsked asked) async {
    await _wiped(asked);
    return const Session.signedOut();
  }

  Future<void> _wipeBefore(_AsAsked asked) async {
    for (final key in const IListConst([
      SecureDeviceStore._wasAccountKey,
      SecureDeviceStore._wasDeviceSeedKey,
      SecureDeviceStore._wasSigningSeedKey,
      SecureDeviceStore._wasMaterialKey,
      SecureDeviceStore._wasVaultKey,
    ])) {
      await asked.delete(key, SecureDeviceStore.unheldApple);
    }
  }
}

final class _AsAsked {
  const _AsAsked({required this.storage, required this.held});

  final FlutterSecureStorage storage;

  final bool held;

  AndroidOptions get _android =>
      held ? SecureDeviceStore.heldAndroid : SecureDeviceStore.unheldAndroid;

  Future<String?> read(String key, IOSOptions apple) => storage.read(
    key: key,
    iOptions: apple,
    mOptions: SecureDeviceStore.macOs,
    aOptions: _android,
  );

  Future<void> write(String key, String value, IOSOptions apple) =>
      storage.write(
        key: key,
        value: value,
        iOptions: apple,
        mOptions: SecureDeviceStore.macOs,
        aOptions: _android,
      );

  Future<void> delete(String key, IOSOptions apple) => storage.delete(
    key: key,
    iOptions: apple,
    mOptions: SecureDeviceStore.macOs,
    aOptions: _android,
  );
}
