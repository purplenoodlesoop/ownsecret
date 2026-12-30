import "dart:convert";
import "dart:math";

import "package:flutter_secure_storage/flutter_secure_storage.dart";
import "package:flutter_secure_storage_platform_interface/flutter_secure_storage_platform_interface.dart";
import "package:ownsecret/address/model/email_address.dart";
import "package:ownsecret/address/model/pair.dart";
import "package:ownsecret/address/model/server_address.dart";
import "package:ownsecret/cipher/model/cipher.dart";
import "package:ownsecret/cipher/model/keys.dart";
import "package:ownsecret/cipher/model/purpose.dart";
import "package:ownsecret/client/model/new_device.dart";
import "package:ownsecret/gen/ownsecret/v1/account.pb.dart";
import "package:ownsecret/phrase/model/recovery_phrase.dart";
import "package:ownsecret/session/model/account.dart";
import "package:ownsecret/session/model/secure_device_store.dart";
import "package:ownsecret/session/model/session.dart";
import "package:ownsecret/session/model/store_enforcement.dart";
import "package:ownsecret/signup/model/new_account.dart";

import "kept.dart";

final class KeptBench {
  const KeptBench({required this.cipher, required this.platform});

  static const account = Account(
    server: ServerAddress(text: "https://vault.example.org"),
    email: EmailAddress(text: "ann@example.org"),
    accountId: "account",
    deviceId: "device",
  );

  factory KeptBench.installed(Cipher cipher) {
    final platform = FakeKeptStore();
    FlutterSecureStoragePlatform.instance = platform;
    return KeptBench(cipher: cipher, platform: platform);
  }

  final Cipher cipher;

  final FakeKeptStore platform;

  SecureDeviceStore storeOf({bool held = true}) => SecureDeviceStore(
    cipher: cipher,
    enforcement: FixedStoreEnforcement(does: held, everyRead: false),
    storage: const FlutterSecureStorage(),
  );

  Future<KeyMaterial> someMaterial({
    int count = KeyMaterial.firstCount,
  }) async =>
      cipher.mintMaterial(await cipher.accountSecretsOf(phrase), count: count);

  static final phrase = RecoveryPhrase.mint(Random(11));

  Future<NewAccount> aSignUp() async {
    final secrets = await cipher.accountSecretsOf(phrase);
    final material = await someMaterial();
    final device = await cipher.mintDeviceSecrets();
    return NewAccount(
      pair: AddressPair(email: account.email, server: account.server),
      request: CreateAccountRequest(
        idempotencyKey: "one",
        email: account.email.text,
        recoverySealedKeyMaterial: (await cipher.sealTo(
          secrets.identity.sealingKey,
          material.encoded,
          const Purpose.keyMaterial(),
        )).value,
        device: device.announcedAs("A device"),
      ),
      device: device,
      material: material,
    );
  }

  Future<SessionSignedIn> aSession({
    int count = KeyMaterial.firstCount,
  }) async => SessionSignedIn(
    account: account,
    device: await cipher.mintDeviceSecrets(),
    material: await someMaterial(count: count),
  );

  Future<Map<String, String>> asKeptBefore() async {
    final device = await cipher.mintDeviceSecrets();
    return {
      "ownsecret.account": jsonEncode(account.toJson()),
      "ownsecret.deviceSeed": base64Encode(device.sealingSeed!.value),
      "ownsecret.deviceSigningSeed": base64Encode(device.signingSeed.value),
      "ownsecret.keyMaterial": base64Encode(
        (await someMaterial()).encoded.value,
      ),
    };
  }

  void holdAsBefore(Map<String, String> kept) {
    for (final one in kept.entries) {
      platform.hold(
        key: one.key,
        value: one.value,
        options: SecureDeviceStore.unheldApple.params,
      );
    }
  }
}
