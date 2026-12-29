import "dart:convert";

import "package:caffeine/caffeine.dart";
import "package:ownsecret/address/model/email_address.dart";
import "package:ownsecret/address/model/server_address.dart";
import "package:ownsecret/address/store/served_from.dart";
import "package:ownsecret/cipher/model/bytes.dart";
import "package:ownsecret/cipher/model/cipher.dart";
import "package:ownsecret/cipher/model/keys.dart";
import "package:ownsecret/cipher/model/purpose.dart";
import "package:ownsecret/cipher/store/cipher.dart";
import "package:ownsecret/client/model/call_failure.dart";
import "package:ownsecret/client/model/new_device.dart";
import "package:ownsecret/client/model/prover.dart";
import "package:ownsecret/client/store/call.dart";
import "package:ownsecret/client/store/client.dart";
import "package:ownsecret/contacts/model/refusal.dart";
import "package:ownsecret/devices/model/account_rotation.dart";
import "package:ownsecret/devices/model/own_device.dart";
import "package:ownsecret/entries/model/entry.dart";
import "package:ownsecret/entries/model/grpc_vault.dart";
import "package:ownsecret/entries/model/vault.dart";
import "package:ownsecret/gen/ownsecret/v1/account.pb.dart";
import "package:ownsecret/gen/ownsecret/v1/common.pb.dart" as contract;
import "package:ownsecret/phrase/model/recovery_phrase.dart";
import "package:ownsecret/phrase/store/phrase.dart";
import "package:ownsecret/session/model/account.dart";
import "package:ownsecret/session/model/device_store.dart";
import "package:ownsecret/session/model/session.dart";
import "package:ownsecret/session/store/session.dart";
import "package:ownsecret/signin/model/recovery.dart";

final recoveryServerTyped = Event<String>();

final recoveryWordsTyped = Event<String>();

final recoverySubmitted = Event<void>();

final recovery = Store<Recovery>.accum((ctx) {
  ctx.on(recoveryServerTyped).set((text) => ctx.current.withServer(text));
  ctx.on(recoveryWordsTyped).set((text) => ctx.current.withWords(text));
  ctx.on(recoverySubmitted).drop((_) => ctx._recover());
  return Recovery.typing(server: ctx.read(servedFrom));
});

extension on StoreAcc<Recovery> {
  Stream<Edit<Recovery>> _recover() async* {
    if (current case RecoveryTyping(:final server, :final words)) {
      switch ((ServerAddressResult.parse(server), PhraseResult.parse(words))) {
        case (ServerAddressRefused(:final problem), _):
          yield (now) => now.refusedWith(problem.refusal);
        case (_, PhraseRefused(:final problem)):
          yield (now) => now.refusedWith(problem.refusal);
        case (
          ServerAddressAccepted(:final address),
          PhraseAccepted(:final phrase),
        ):
          yield (_) => Recovery.working(server: server, words: words);
          try {
            final refusal = await read(deviceStore).refusal(address.url.host);
            if (refusal != null) {
              yield (now) => now.refusedWith(refusal);
              return;
            }
            await _bringBack(address, phrase);
            yield (_) => Recovery.typing(server: read(servedFrom));
          } on CallFailure catch (failure) {
            yield (now) => now.refusedWith(failure.reason);
          } on Object catch (error) {
            yield (now) => now.refusedWith(CallFailure.unforeseen(error));
          }
      }
    }
  }

  Future<void> _bringBack(ServerAddress server, RecoveryPhrase phrase) async {
    final keys = read(cipher);
    final secrets = await keys.accountSecretsOf(phrase);
    final device = await keys.mintDeviceSecrets();
    final name = await read(deviceNames).read();
    if (!await answered(server, (client) => client.takesPresentKeys())) {
      throw const CallFailure.refused(AccountRotation.serverTooOld);
    }
    final begun = await answered(
      server,
      (client) => client.accounts.beginRecovery(
        BeginRecoveryRequest(),
        options: client.unary(),
      ),
    );
    final signature = await keys.signAsAccount(
      secrets,
      keys.recoveryMessage(
        challenge: begun.challenge,
        sealingKey: device.sealingKey!,
        signingKey: device.signingKey,
      ),
    );
    final answer = await answered(
      server,
      (client) => client.accounts.recover(
        RecoverRequest(
          idempotencyKey: device._recoveryKey,
          identity: contract.AccountIdentity(
            signingKey: secrets.identity.signingKey.value,
            sealingKey: secrets.identity.sealingKey.value,
          ),
          device: device.announcedAs(name),
          challenge: begun.challenge,
          deviceSignature: signature.value,
        ),
        options: client.unary(),
      ),
      provenBy: KeyProver.of(keys, device),
    );
    final material = await _material(
      keys,
      secrets,
      Bytes.of(answer.recoverySealedKeyMaterial),
    );
    final address = EmailAddressResult.parse(answer.email);
    if (address is! EmailAddressAccepted) {
      throw const CallFailure.refused(
        "What came back names no address for this account.",
      );
    }
    sessionKept(
      this,
      await _settled(
        keys,
        secrets,
        SessionSignedIn(
          account: Account(
            server: server,
            accountId: answer.accountId,
            deviceId: answer.deviceId,
            email: address.address,
          ),
          device: device,
          material: material,
        ),
      ),
    );
  }

  Future<KeyMaterial> _material(
    Cipher keys,
    AccountSecrets secrets,
    Bytes sealed,
  ) async {
    final opened = Cipher.isPresentlySealed(sealed)
        ? await keys.openSealed(
            secrets.sealingSeed,
            sealed,
            const Purpose.keyMaterial(),
          )
        : await keys.openFormerly(secrets.former.sealingSeed, sealed);
    if (opened == null) {
      throw const CallFailure.refused(
        "What came back does not open with those words.",
      );
    }
    final material = KeyMaterial.decode(opened);
    if (material == null ||
        !secrets.own(material) ||
        !await keys.vouchesFor(material.recovery, material)) {
      throw const CallFailure.refused(
        "What came back is not this account's own key material.",
      );
    }
    return material;
  }

  Future<SessionSignedIn> _settled(
    Cipher keys,
    AccountSecrets secrets,
    SessionSignedIn held,
  ) async {
    final dialled = read(dialler).dial(held.account.server);
    final client = dialled.provenBy(KeyProver.of(keys, held.device));
    final vault = GrpcVault(latest: () => client);
    try {
      if (!held.material.isFormer) {
        await OwnDevice(vault: vault, keys: keys, held: held).known();
        return held;
      }
      return await AccountRotation(
        vault: vault,
        keys: keys,
        secrets: secrets,
        cutOffId: () => VaultEntry.mintId(read(randomness)),
      ).moved(held);
    } on VaultFailure catch (failure) {
      throw CallFailure.refused(failure.reason);
    } on ShareRefusal catch (refusal) {
      throw CallFailure.refused(refusal.reason);
    } finally {
      await dialled.close();
    }
  }
}

extension on DeviceSecrets {
  String get _recoveryKey => "recover-${base64Url.encode(signingKey.value)}";
}
