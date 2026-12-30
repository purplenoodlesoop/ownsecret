import "dart:convert";

import "package:fast_immutable_collections/fast_immutable_collections.dart";
import "package:flutter/services.dart";
import "package:flutter_secure_storage/flutter_secure_storage.dart";
import "package:ownsecret/cipher/model/cipher.dart";
import "package:ownsecret/session/model/device_store.dart";
import "package:ownsecret/session/model/kept.dart";
import "package:ownsecret/session/model/kept_sessions.dart";
import "package:ownsecret/session/model/readiness.dart";
import "package:ownsecret/session/model/session.dart";
import "package:ownsecret/session/model/store_enforcement.dart";
import "package:ownsecret/signup/model/new_account.dart";

part "secure_device_keeping.dart";

final class SecureDeviceStore implements DeviceStore {
  SecureDeviceStore({
    required this.cipher,
    required this.enforcement,
    FlutterSecureStorage? storage,
  }) : _storage = storage ?? const FlutterSecureStorage();

  final Cipher cipher;

  KeptSessions get _sessions => KeptSessions(cipher);

  final StoreEnforcement enforcement;

  final FlutterSecureStorage _storage;

  static const _heldKey = "ownsecret.kept";
  static const _unheldKey = "ownsecret.keptUnheld";

  static const _begunKey = "ownsecret.begun";
  static const _begunUnheldKey = "ownsecret.begunUnheld";

  static const _wasAccountKey = "ownsecret.account";
  static const _wasDeviceSeedKey = "ownsecret.deviceSeed";
  static const _wasSigningSeedKey = "ownsecret.deviceSigningSeed";
  static const _wasMaterialKey = "ownsecret.keyMaterial";

  static const accessibility = KeychainAccessibility.first_unlock_this_device;

  static const reason = "Unlock OwnSecret";

  static const heldApple = IOSOptions(
    accessibility: accessibility,
    accessControlFlags: [
      AccessControlFlag.biometryCurrentSet,
      AccessControlFlag.devicePasscode,
      AccessControlFlag.or,
    ],
  );

  static const unheldApple = IOSOptions(accessibility: accessibility);

  static const macOs = MacOsOptions(
    accessibility: accessibility,
    usesDataProtectionKeychain: false,
  );

  static const heldAndroid = AndroidOptions.biometric(
    resetOnError: false,
    biometricPromptTitle: reason,
    requireBiometricConfirmation: false,
  );

  static const unheldAndroid = AndroidOptions(resetOnError: false);

  static const _wasVaultKey = "ownsecret.vaultKey";

  @override
  Future<Kept> read() async {
    final asked = await _asAsked();
    try {
      final held = await _keptSession(asked) ?? await _keptSignUp(asked);
      return Kept.read(held ?? await _forgotten(asked));
    } on PlatformException catch (thrown) {
      return switch (KeptRefusal.of(thrown)) {
        KeptRefusal.forgotten => Kept.read(await _forgotten(asked)),
        KeptRefusal.refused => const Kept.refused(),
      };
    } on FormatException catch (_) {
      return Kept.read(await _forgotten(asked));
    }
  }

  @override
  Future<void> keep(SessionSignedIn session) async =>
      _kept(session, await _asAsked());

  @override
  Future<void> begin(NewAccount account) async =>
      _begun(account, await _asAsked());

  @override
  Future<void> giveUp() async => _givenUp(await _asAsked());

  @override
  Future<void> wipe() async => _wiped(await _asAsked());

  @override
  Future<bool> holdsAnother(String deviceId) async => false;

  @override
  Future<Readiness> ready(String named) async => const Readiness.ready();

  @override
  bool get forgettable => false;

  Future<_AsAsked> _asAsked() async =>
      _AsAsked(storage: _storage, held: await enforcement.enforced());

  Future<void> _kept(SessionSignedIn session, _AsAsked asked) async {
    final kept = jsonEncode(_sessions.held(session));
    if (asked.held) {
      await asked.write(_heldKey, kept, SecureDeviceStore.heldApple);
      await asked.delete(_unheldKey, SecureDeviceStore.unheldApple);
    } else {
      await asked.write(_unheldKey, kept, SecureDeviceStore.unheldApple);
      await asked.delete(_heldKey, SecureDeviceStore.heldApple);
    }
    await _givenUp(asked);
    await _wipeBefore(asked);
  }

  Future<void> _wiped(_AsAsked asked) async {
    await asked.delete(_heldKey, SecureDeviceStore.heldApple);
    await asked.delete(_unheldKey, SecureDeviceStore.unheldApple);
    await _givenUp(asked);
    await _wipeBefore(asked);
  }

  Future<Session?> _keptSession(_AsAsked asked) async {
    final held = await asked.read(_heldKey, SecureDeviceStore.heldApple);
    if (held != null) {
      final session = await _sessions.of(jsonDecode(held));
      return asked.held ? session : _keptAgain(session, asked);
    }
    final unheld = await asked.read(_unheldKey, SecureDeviceStore.unheldApple);
    if (unheld != null) {
      final session = await _sessions.of(jsonDecode(unheld));
      return asked.held ? _keptAgain(session, asked) : session;
    }
    final before = await _keptBefore(asked);
    return before == null ? null : _keptAgain(before, asked);
  }

  Future<Session?> _keptBefore(_AsAsked asked) async {
    final account = await asked.read(
      _wasAccountKey,
      SecureDeviceStore.unheldApple,
    );
    final sealingSeed = await asked.read(
      _wasDeviceSeedKey,
      SecureDeviceStore.unheldApple,
    );
    final signingSeed = await asked.read(
      _wasSigningSeedKey,
      SecureDeviceStore.unheldApple,
    );
    final material = await asked.read(
      _wasMaterialKey,
      SecureDeviceStore.unheldApple,
    );
    if (account == null ||
        sealingSeed == null ||
        signingSeed == null ||
        material == null) {
      return null;
    }
    return _sessions.signedIn(
      account: jsonDecode(account),
      formerSealingSeed: sealingSeed,
      signingSeed: signingSeed,
      material: material,
    );
  }
}
