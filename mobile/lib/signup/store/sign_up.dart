import "dart:convert";

import "package:caffeine/caffeine.dart";
import "package:fast_immutable_collections/fast_immutable_collections.dart";
import "package:ownsecret/address/model/availability.dart";
import "package:ownsecret/address/model/pair.dart";
import "package:ownsecret/address/store/served_from.dart";
import "package:ownsecret/cipher/model/cipher.dart";
import "package:ownsecret/cipher/model/keys.dart";
import "package:ownsecret/cipher/model/purpose.dart";
import "package:ownsecret/cipher/store/cipher.dart";
import "package:ownsecret/client/model/call_failure.dart";
import "package:ownsecret/client/model/new_device.dart";
import "package:ownsecret/client/model/prover.dart";
import "package:ownsecret/client/store/call.dart";
import "package:ownsecret/devices/model/account_rotation.dart";
import "package:ownsecret/gen/ownsecret/v1/account.pb.dart";
import "package:ownsecret/gen/ownsecret/v1/common.pb.dart" as contract;
import "package:ownsecret/phrase/model/recovery_phrase.dart";
import "package:ownsecret/phrase/store/phrase.dart";
import "package:ownsecret/session/model/account.dart";
import "package:ownsecret/session/model/device_store.dart";
import "package:ownsecret/session/model/session.dart";
import "package:ownsecret/session/store/session.dart";
import "package:ownsecret/signup/model/new_account.dart";
import "package:ownsecret/signup/model/sign_up.dart";

final signUpEmailTyped = Event<String>();

final signUpServerTyped = Event<String>();

final signUpSubmitted = Event<void>();

final signUpPhraseKept = Event<void>();

final signUpWordTyped = Event<AskedWord>();

final signUpWentBack = Event<void>();

final signUpConfirmed = Event<void>();

final signUpReset = Event<void>();

final signUp = Store<SignUp>.accum((ctx) {
  ctx.on(signUpEmailTyped).set((text) => ctx.current.withEmail(text));
  ctx.on(signUpServerTyped).set((text) => ctx.current.withServer(text));
  ctx.on(signUpWordTyped).set((word) => ctx.current.withWord(word));
  ctx.on(signUpWentBack).parallel((_) async* {
    if (ctx.current case SignUpConfirming(:final pair, :final phrase)) {
      yield (_) => SignUp.reading(pair: pair, phrase: phrase);
    }
  });
  ctx.on(signUpReset).set((_) => SignUp.asking(server: ctx.read(servedFrom)));
  ctx.on(signUpPhraseKept).parallel((_) async* {
    if (ctx.current case SignUpReading(:final pair, :final phrase)) {
      yield (_) => SignUp.confirming(
        pair: pair,
        phrase: phrase,
        words: RecoveryPhrase.positionsToAsk(ctx.read(randomness))
            .map((position) => AskedWord(position: position))
            .toIList(),
      );
    }
  });
  ctx.on(signUpSubmitted).drop((_) => ctx._check());
  ctx.on(signUpConfirmed).drop((_) => ctx._create());
  return SignUp.asking(server: ctx.read(servedFrom));
});

extension on StoreAcc<SignUp> {
  Stream<Edit<SignUp>> _check() async* {
    if (current case SignUpAsking(:final email, :final server)) {
      switch (PairResult.read(email, server)) {
        case PairRefused(:final reason):
          yield (now) => now.refusedWith(reason);
        case Paired(:final pair):
          yield (_) => SignUp.checking(email: email, server: server);
          try {
            final refusal =
                await _availability(pair) ??
                await read(deviceStore).refusal(pair.email.text);
            yield (now) => refusal == null
                ? SignUp.reading(
                    pair: pair,
                    phrase: RecoveryPhrase.mint(read(randomness)),
                  )
                : now.refusedWith(refusal);
          } on CallFailure catch (failure) {
            yield (now) => now.refusedWith(failure.reason);
          } on Object catch (error) {
            yield (now) => now.refusedWith(CallFailure.unforeseen(error));
          }
      }
    }
  }

  Stream<Edit<SignUp>> _create() async* {
    if (current case SignUpConfirming(
      :final pair,
      :final phrase,
      :final words,
      :final asked,
    )) {
      if (!phrase.cameBack(words)) {
        yield (now) =>
            now.refusedWith("Those are not the words of the phrase.");
        return;
      }
      yield (_) => SignUp.creating(pair: pair, phrase: phrase, words: words);
      try {
        final wanted = asked ?? await _asking(pair, phrase);
        try {
          await _make(pair, wanted);
          yield (_) => SignUp.asking(server: read(servedFrom));
        } on CallUnreachable catch (failure) {
          yield (now) => now.unansweredWith(wanted, failure.reason);
        }
      } on CallFailure catch (failure) {
        final awaited = await _whyRefused(pair, failure);
        yield (now) => now.refusedWith(awaited);
      } on Object catch (error) {
        yield (now) => now.refusedWith(CallFailure.unforeseen(error));
      }
    }
  }

  Future<NewAccount> _asking(AddressPair pair, RecoveryPhrase phrase) async {
    final keys = read(cipher);
    final secrets = await keys.accountSecretsOf(phrase);
    final device = await keys.mintDeviceSecrets();
    final material = await keys.mintMaterial(
      secrets,
      count: KeyMaterial.firstCount,
    );
    final entrusted = await keys.sealTo(
      secrets.identity.sealingKey,
      material.encoded,
      const Purpose.keyMaterial(),
    );
    final accountKey = await keys.accountKeyOf(material);
    final proof = await keys.accountKeyProofOf(secrets, accountKey);
    final name = await read(deviceNames).read();
    return NewAccount(
      device: device,
      material: material,
      request: CreateAccountRequest(
        idempotencyKey: secrets.identity._creationKey,
        email: pair.email.text,
        identity: contract.AccountIdentity(
          signingKey: secrets.identity.signingKey.value,
          sealingKey: secrets.identity.sealingKey.value,
        ),
        recoverySealedKeyMaterial: entrusted.value,
        device: device.announcedAs(
          name,
          vouch: await keys.vouchOf(
            material.seed,
            signingKey: device.signingKey,
            sealingKey: device.sealingKey!,
          ),
        ),
        accountKey: accountKey.value,
        accountKeyProof: proof.value,
      ),
    );
  }

  Future<void> _make(AddressPair pair, NewAccount wanted) async {
    final answer = await answered(
      pair.server,
      (client) => client.accounts.createAccount(
        wanted.request,
        options: client.unary(),
      ),
      provenBy: KeyProver.of(read(cipher), wanted.device),
    );
    sessionKept(
      this,
      SessionSignedIn(
        account: Account(
          server: pair.server,
          email: pair.email,
          accountId: answer.accountId,
          deviceId: answer.deviceId,
        ),
        device: wanted.device,
        material: wanted.material,
      ),
    );
  }

  Future<String?> _availability(AddressPair pair) async {
    if (!await answered(pair.server, (client) => client.takesPresentKeys())) {
      return AccountRotation.serverTooOld;
    }
    final answer = await answered(
      pair.server,
      (client) => client.accounts.checkAddress(
        CheckAddressRequest(email: pair.email.text),
        options: client.unary(),
      ),
    );
    return answer.availability.signUpRefusal;
  }

  Future<String> _whyRefused(AddressPair pair, CallFailure failure) async {
    if (failure case CallUnreachable(:final reason)) {
      return reason;
    }
    try {
      return await _availability(pair) ?? failure.reason;
    } on CallFailure catch (_) {
      return failure.reason;
    }
  }
}

extension on AccountIdentity {
  String get _creationKey =>
      "create-account-${base64Url.encode(signingKey.classical.value)}";
}
