import "dart:math";

import "package:ownsecret/cipher/model/bytes.dart";
import "package:ownsecret/cipher/model/cipher.dart";
import "package:ownsecret/cipher/model/keys.dart";
import "package:ownsecret/entries/model/entry.dart";
import "package:ownsecret/entries/model/opening.dart";
import "package:ownsecret/phrase/model/recovery_phrase.dart";

import "harness.dart";
import "steps.dart";

extension HarnessSteps on Harness {
  Future<RecoveryPhrase> anAccountNoDeviceOf(
    String email, {
    int seed = 7,
  }) async {
    final holder = await holderOn(email, name: "Its device", seed: seed);
    await holder.device.dispose();
    return holder.phrase;
  }

  Future<Holder> holderOn(
    String email, {
    String name = "A device",
    int seed = 1,
  }) async {
    final device = this.device(name: name, seed: seed);
    final phrase = await device.scope.signUpWith(email);
    return Holder(
      email: email,
      phrase: phrase,
      secrets: await Harness.cipher.accountSecretsOf(phrase),
      device: device,
    );
  }

  Future<(Device, Device, RecoveryPhrase)> twoDevices() async {
    final first = device(name: "First device");
    final phrase = await first.scope.signUpWith("ann@example.org");
    final second = device(name: "Second device", seed: 2);
    await second.scope.joinAs(first.scope, "ann@example.org");
    return (first, second, phrase);
  }

  Future<bool> materialOpens(
    KeyMaterial material,
    String email,
    String entryId,
  ) async {
    final held = (World.folded(email), entryId);
    final row = world.entries[held];
    return row != null &&
        await Harness.cipher.openedEntry(material, world.asOwned(held, row)) !=
            null;
  }

  Future<bool> keyOpens({
    required EntryKey entryKey,
    required String ownerEmail,
    required String ownerAccountId,
    required String entryId,
  }) async {
    final row = world.entries[(World.folded(ownerEmail), entryId)];
    return row != null &&
        await Harness.cipher.openEntry(
              entryKey.key,
              Bytes.of(row.sealedContent),
              boundTo: Harness.cipher.entrySealBinding(
                accountId: ownerAccountId,
                entryId: entryId,
                version: row.version,
                formerly: entryKey.isFormer,
              ),
            ) !=
            null;
  }

  Future<bool> keptKeyOpens(VaultEntry kept, String ownerEmail) => keyOpens(
    entryKey: kept.entryKey,
    ownerEmail: ownerEmail,
    ownerAccountId: kept.ownerAccountId,
    entryId: kept.entryId,
  );
}

extension MaterialSteps on AccountSecrets {
  Future<KeyMaterial> materialAt({required int count}) =>
      Harness.cipher.mintMaterial(this, count: count);

  static Future<KeyMaterial> underAnotherIdentity({required int count}) async =>
      (await Harness.cipher.accountSecretsOf(RecoveryPhrase.mint(Random(101))))
          .materialAt(count: count);
}

extension ServerMinting on AccountIdentity {
  Future<KeyMaterial> mintedByTheServer({required int count}) async {
    final its = await Harness.cipher.accountSecretsOf(
      RecoveryPhrase.mint(Random(99)),
    );
    final unsigned = (await Harness.cipher.mintMaterial(
      its,
      count: count,
    )).copyWith(recovery: this);
    return unsigned.copyWith(
      proof: await Harness.cipher.signAsAccount(
        its,
        Harness.cipher.keyMaterialMessage(unsigned),
      ),
    );
  }
}
