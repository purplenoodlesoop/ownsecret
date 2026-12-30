import "dart:convert";

import "package:caffeine/caffeine.dart";
import "package:fast_immutable_collections/fast_immutable_collections.dart";
import "package:grpc/grpc.dart";
import "package:ownsecret/address/model/availability.dart";
import "package:ownsecret/address/model/pair.dart";
import "package:ownsecret/address/store/served_from.dart";
import "package:ownsecret/app/store/foregrounds.dart";
import "package:ownsecret/app/store/network.dart";
import "package:ownsecret/app/wakes.dart";
import "package:ownsecret/cipher/model/cipher.dart";
import "package:ownsecret/cipher/model/keys.dart";
import "package:ownsecret/cipher/model/purpose.dart";
import "package:ownsecret/cipher/store/cipher.dart";
import "package:ownsecret/client/model/call_failure.dart";
import "package:ownsecret/client/model/new_device.dart";
import "package:ownsecret/client/model/prover.dart";
import "package:ownsecret/client/store/call.dart";
import "package:ownsecret/devices/model/account_rotation.dart";
import "package:ownsecret/finishing/store/finishing.dart";
import "package:ownsecret/gen/ownsecret/v1/account.pb.dart";
import "package:ownsecret/gen/ownsecret/v1/common.pb.dart" as contract;
import "package:ownsecret/phrase/model/recovery_phrase.dart";
import "package:ownsecret/phrase/store/phrase.dart";
import "package:ownsecret/session/model/account.dart";
import "package:ownsecret/session/model/device_store.dart";
import "package:ownsecret/session/model/session.dart";
import "package:ownsecret/session/store/session.dart";
import "package:ownsecret/signup/model/attempt.dart";
import "package:ownsecret/signup/model/new_account.dart";
import "package:ownsecret/signup/model/setback.dart";
import "package:ownsecret/signup/model/sign_up.dart";
import "package:ownsecret/unlock/model/unlock.dart";
import "package:ownsecret/unlock/store/unlock.dart";

final signUpEmailTyped = Event<String>();

final signUpServerTyped = Event<String>();

final signUpSubmitted = Event<void>();

final signUpPhraseKept = Event<void>();

final signUpWordTyped = Event<AskedWord>();

final signUpWentBack = Event<void>();

final signUpConfirmed = Event<void>();

final signUpGivenUp = Event<void>();

final signUpReset = Event<void>();

final _attempted = Event<Attempt>();

final signUp = Store<SignUp>.accum((ctx) {
  final wakes = Wakes();
  final heard = [
    ctx.read(network).changed.listen((_) => wakes.wake()),
    ctx.read(foregrounds).resumed.listen((_) => wakes.wake()),
  ];
  ctx.on(ctx.dispose).parallel((_) async* {
    await Future.wait(heard.map((one) => one.cancel()));
    await wakes.end();
  });
  ctx.on(signUpEmailTyped).set((text) => ctx.current.withEmail(text));
  ctx.on(signUpServerTyped).set((text) => ctx.current.withServer(text));
  ctx.on(signUpWordTyped).set((word) => ctx.current.withWord(word));
  ctx.on(signUpWentBack).set((_) => ctx.current.readAgain);
  ctx.on(signUpReset).set((_) => SignUp.asking(server: ctx.read(servedFrom)));
  ctx.on(signUpPhraseKept).parallel((_) async* {
    if (ctx.current case SignUpReading(
      :final pair,
      :final phrase,
      :final asked,
    )) {
      yield (_) => SignUp.confirming(
        pair: pair,
        phrase: phrase,
        asked: asked,
        words: RecoveryPhrase.positionsToAsk(ctx.read(randomness))
            .map((position) => AskedWord(position: position))
            .toIList(),
      );
    }
  });
  ctx.on(signUpSubmitted).drop((_) => ctx._check());
  ctx.on(signUpConfirmed).drop((_) => ctx._create());
  ctx.on(signUpGivenUp).drop((_) async* {
    final isKept = ctx.current.wanted != null;
    yield (now) => now.givenUp;
    wakes.wake();
    if (isKept) {
      await ctx._forget();
    }
  });
  ctx.on(_attempted).restart((attempt) => ctx._attempt(attempt, wakes));
  ctx.on(session).parallel((held) async* {
    switch (held) {
      case SessionSignedOut(:final begun?):
        yield (_) => SignUp.goingOn(asked: begun);
        _attempted(ctx, Attempt(begun));
      case SessionUnread() when ctx.current.wanted != null:
        yield (_) => SignUp.asking(server: ctx.read(servedFrom));
        wakes.wake();
      case SessionUnread() || SessionSignedOut() || SessionSignedIn():
        return;
    }
  });
  if (ctx.read(session) case SessionSignedOut(:final begun?)) {
    _attempted(ctx, Attempt(begun));
    return SignUp.goingOn(asked: begun);
  }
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
    final asked = current;
    if (asked case SignUpConfirming(:final phrase, :final words)
        when !phrase.cameBack(words)) {
      yield (now) => now.metBy(const Setback.otherWords());
      return;
    }
    yield (now) => now.trying;
    if (asked.wanted case final wanted?) {
      _attempted(this, Attempt(wanted));
    } else if (asked case SignUpConfirming(:final pair, :final phrase)) {
      try {
        final wanted = await _asking(pair, phrase);
        await read(deviceStore).begin(wanted);
        yield (now) => _isOpen
            ? now.keeping(wanted)
            : SignUp.asking(server: read(servedFrom));
        if (current.wants(wanted)) {
          _attempted(this, Attempt(wanted));
        } else if (_isOpen) {
          await _forget();
        }
      } on Object catch (error) {
        yield (now) =>
            now.metBy(Setback.passing(CallFailure.unforeseen(error)));
      }
    }
  }

  Stream<Edit<SignUp>> _attempt(Attempt attempt, Wakes wakes) async* {
    final Attempt(:wanted, :wait) = attempt;
    try {
      await finishingOff(() => _make(wanted));
      yield (now) =>
          now.wants(wanted) ? SignUp.asking(server: read(servedFrom)) : now;
    } on CallUnreachable catch (failure) {
      yield (now) => now._metBy(wanted, Setback.unanswered(failure.reason));
      if (!current.wants(wanted)) {
        return;
      }
      await wakes.pause(wait, isHidden: read(foregrounds).isHidden);
      yield (now) => now;
      if (!wakes.over && current.wants(wanted)) {
        _attempted(this, attempt.next);
      }
    } on CallRefused catch (failure) {
      final met = failure.isLasting
          ? Setback.lasting(await _whyRefused(wanted.pair, failure))
          : Setback.passing(failure.reason);
      yield (now) => now._metBy(wanted, met);
      if (failure.isLasting) {
        await _forget();
      }
    } on Object catch (error) {
      yield (now) =>
          now._metBy(wanted, Setback.passing(CallFailure.unforeseen(error)));
    }
  }

  Future<void> _forget() async {
    await read(deviceStore).giveUp();
    if (read(session) case SessionSignedOut(begun: _?)) {
      sessionRead(this);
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
      pair: pair,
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

  bool get _isOpen => read(unlock) is UnlockOpened;

  Future<void> _make(NewAccount wanted) async {
    final pair = wanted.pair;
    final answer = await answered(
      pair.server,
      (client) => _isOpen
          ? client.accounts
                .createAccount(wanted.request, options: client.unary())
                .timeout(
                  read(finishingLimit),
                  onTimeout: () => throw const GrpcError.deadlineExceeded(),
                )
          : throw const CallFailure.unreachable(CallFailure.unreachableReason),
      provenBy: KeyProver.of(read(cipher), wanted.device),
    );
    if (_isOpen && !current.wants(wanted)) {
      return;
    }
    final made = SessionSignedIn(
      account: Account(
        server: pair.server,
        email: pair.email,
        accountId: answer.accountId,
        deviceId: answer.deviceId,
      ),
      device: wanted.device,
      material: wanted.material,
    );
    await read(deviceStore).keep(made);
    sessionTaken(this, made);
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
    try {
      return await _availability(pair) ?? failure.reason;
    } on CallFailure catch (_) {
      return failure.reason;
    }
  }
}

extension on SignUp {
  SignUp _metBy(NewAccount wanted, Setback setback) =>
      wants(wanted) ? metBy(setback) : this;
}

extension on AccountIdentity {
  String get _creationKey =>
      "create-account-${base64Url.encode(signingKey.classical.value)}";
}
