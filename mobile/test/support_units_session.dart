import "dart:math";

import "package:caffeine/caffeine.dart";
import "package:ownsecret/address/model/email_address.dart";
import "package:ownsecret/address/model/server_address.dart";
import "package:ownsecret/app/foregrounds.dart";
import "package:ownsecret/app/store/foregrounds.dart";
import "package:ownsecret/cipher/model/cipher.dart";
import "package:ownsecret/cipher/model/keys.dart";
import "package:ownsecret/phrase/model/recovery_phrase.dart";
import "package:ownsecret/session/model/account.dart";
import "package:ownsecret/session/model/device_store.dart";
import "package:ownsecret/session/model/session.dart";
import "package:ownsecret/session/model/store_enforcement.dart";
import "package:ownsecret/session/store/enforcement.dart";
import "package:ownsecret/session/store/session.dart";
import "package:ownsecret/unlock/model/frames.dart";
import "package:ownsecret/unlock/model/platform_credential.dart";
import "package:ownsecret/unlock/store/credential.dart";
import "package:ownsecret/unlock/store/frames.dart";
import "package:ownsecret/unlock/store/unlock.dart";

import "fake/enforcement.dart";
import "fake/foregrounds.dart";

extension SessionScope on DeviceStore {
  Scope scoped({
    PlatformCredential credential = const NoPlatformCredential(),
    TestForegrounds? screen,
    StoreAsking asks = StoreAsking.never,
  }) => Scope(
    overrides: {
      session,
      reach,
      unlock,
      deviceStore.overrideWith(Store<DeviceStore>.accum((_) => this)),
      platformCredential.overrideWith(
        Store<PlatformCredential>.accum((_) => credential),
      ),
      storeEnforcement.overrideWith(
        Store<StoreEnforcement>.accum((_) => asks.enforcement),
      ),
      frames.overrideWith(Store<Frames>.accum((_) => const DrawnFrames())),
      foregrounds.overrideWith(
        Store<Foregrounds>.accum((_) => screen ?? TestForegrounds()),
      ),
    },
  );
}

extension SessionMinting on Cipher {
  Future<SessionSignedIn> aSession() async => SessionSignedIn(
    account: const Account(
      server: ServerAddress(text: "https://vault.example.org"),
      email: EmailAddress(text: "ann@example.org"),
      accountId: "account",
      deviceId: "device",
    ),
    device: await mintDeviceSecrets(),
    material: await mintMaterial(
      await accountSecretsOf(RecoveryPhrase.mint(Random(11))),
      count: KeyMaterial.firstCount,
    ),
  );
}
