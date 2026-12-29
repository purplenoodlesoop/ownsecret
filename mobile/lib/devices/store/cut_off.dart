import "package:caffeine/caffeine.dart";
import "package:ownsecret/cipher/model/cipher.dart";
import "package:ownsecret/cipher/model/keys.dart";
import "package:ownsecret/cipher/store/cipher.dart";
import "package:ownsecret/client/model/call_failure.dart";
import "package:ownsecret/client/store/connection.dart";
import "package:ownsecret/contacts/model/refusal.dart";
import "package:ownsecret/devices/model/account_rotation.dart";
import "package:ownsecret/devices/model/cut_off.dart";
import "package:ownsecret/devices/store/devices.dart";
import "package:ownsecret/entries/model/entry.dart";
import "package:ownsecret/entries/model/vault.dart";
import "package:ownsecret/entries/store/entries.dart";
import "package:ownsecret/phrase/model/ownership.dart";
import "package:ownsecret/phrase/model/recognition.dart";
import "package:ownsecret/phrase/model/recovery_phrase.dart";
import "package:ownsecret/phrase/store/phrase.dart";
import "package:ownsecret/session/model/session.dart";
import "package:ownsecret/session/store/material.dart";
import "package:ownsecret/session/store/session.dart";

typedef Cutting = ({String deviceId, String name});

final cutOffAsked = Event<Cutting>();

final cutOffWordsTyped = Event<String>();

final cutOffSubmitted = Event<void>();

final cutOffDropped = Event<void>();

final cutOff = Store<CutOff>.accum((ctx) {
  ctx
      .on(cutOffAsked)
      .set(
        (cutting) =>
            CutOff.asking(deviceId: cutting.deviceId, name: cutting.name),
      );
  ctx.on(cutOffWordsTyped).set((text) => ctx.current.withWords(text));
  ctx.on(cutOffDropped).set((_) => const CutOff.none());
  ctx.on(cutOffSubmitted).drop((_) => ctx._cut());
  ctx.on(session).parallel((held) async* {
    if (held is! SessionSignedIn) {
      yield (_) => const CutOff.none();
    }
  });
  return const CutOff.none();
});

extension on StoreAcc<CutOff> {
  Stream<Edit<CutOff>> _cut() async* {
    if (current case CutOffAsking(:final deviceId, :final name, :final words)) {
      final held = read(session);
      final talking = read(vault);
      if (held is! SessionSignedIn || talking == null) {
        return;
      }
      switch (PhraseResult.parse(words)) {
        case PhraseRefused(:final problem):
          yield (now) => now.refusedWith(problem.refusal);
        case PhraseAccepted(:final phrase):
          final secrets = await read(cipher)
              .ownSecretsOf(phrase, held.material);
          if (secrets == null) {
            yield (now) => now.refusedWith(Answer.notTheAccounts.said);
            return;
          }
          yield (_) => CutOff.working(deviceId: deviceId, name: name);
          yield* _tell(held, talking, secrets, deviceId);
      }
    }
  }

  Stream<Edit<CutOff>> _tell(
    SessionSignedIn held,
    Vault talking,
    AccountSecrets secrets,
    String deviceId,
  ) async* {
    try {
      await _cutting(held, talking, secrets, deviceId);
      entriesReread(this);
      devicesRead(this);
      yield (_) => const CutOff.none();
    } on UnsealableKey catch (_) {
      yield (now) => now.refusedWith(UnsealableKey.reason);
    } on NotMoved catch (_) {
      yield (now) => now.refusedWith(NotMoved.reason);
    } on ShareRefusal catch (refusal) {
      yield (now) => now.refusedWith(refusal.reason);
    } on CallFailure catch (failure) {
      yield (now) => now.refusedWith(failure.reason);
    } on VaultFailure catch (failure) {
      yield (now) => now.refusedWith(failure.reason);
    } on Object catch (error) {
      yield (now) => now.refusedWith(CallFailure.unforeseen(error));
    }
  }

  Future<void> _cutting(
    SessionSignedIn held,
    Vault talking,
    AccountSecrets secrets,
    String deviceId,
  ) async => sessionKept(
    this,
    await AccountRotation(
      vault: talking,
      keys: read(cipher),
      secrets: secrets,
      cutOffId: () => VaultEntry.mintId(read(randomness)),
    ).withoutDevice(await withPresentKey(held), deviceId),
  );
}
