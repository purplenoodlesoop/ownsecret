import "package:caffeine/caffeine.dart";
import "package:ownsecret/cipher/model/cipher.dart";
import "package:ownsecret/cipher/store/cipher.dart";
import "package:ownsecret/client/model/call_failure.dart";
import "package:ownsecret/client/store/connection.dart";
import "package:ownsecret/contacts/model/refusal.dart";
import "package:ownsecret/devices/model/account_rotation.dart";
import "package:ownsecret/devices/store/devices.dart";
import "package:ownsecret/entries/model/entry.dart";
import "package:ownsecret/entries/model/vault.dart";
import "package:ownsecret/entries/store/entries.dart";
import "package:ownsecret/phrase/model/ownership.dart";
import "package:ownsecret/phrase/model/recognition.dart";
import "package:ownsecret/phrase/model/recovery_phrase.dart";
import "package:ownsecret/phrase/store/phrase.dart";
import "package:ownsecret/renewal/model/renewal_ask.dart";
import "package:ownsecret/renewal/model/standing.dart";
import "package:ownsecret/renewal/store/renewing.dart";
import "package:ownsecret/session/model/reach.dart";
import "package:ownsecret/session/model/session.dart";
import "package:ownsecret/session/store/material.dart";
import "package:ownsecret/session/store/session.dart";
import "package:ownsecret/unlock/model/unlock.dart";
import "package:ownsecret/unlock/store/unlock.dart";

final renewalLooked = Event<void>();

final renewalWordsTyped = Event<String>();

final renewalGiven = Event<void>();

final renewalPutAside = Event<void>();

final renewalAsk = Store<RenewalAsk>.accum((ctx) {
  ctx.on(unlock).parallel((open) async* {
    if (open is UnlockOpened) {
      yield (_) => const RenewalAsk.due();
      renewalLooked(ctx);
    }
  });
  ctx.on(session).parallel((held) async* {
    if (held is! SessionSignedIn) {
      yield (_) => const RenewalAsk.due();
    }
    renewalLooked(ctx);
  });
  ctx.on(reach).run((_) => renewalLooked(ctx));
  ctx.on(vault).run((_) => renewalLooked(ctx));
  ctx.on(renewing).parallel((standing) async* {
    if (standing == Standing.behind && ctx.current is RenewalAsking) {
      yield (_) => const RenewalAsk.held();
    }
  });
  ctx.on(renewalLooked).drop((_) => ctx._looking());
  ctx.on(renewalWordsTyped).set((text) => ctx.current.withWords(text));
  ctx.on(renewalGiven).drop((_) => ctx._giving());
  ctx.on(renewalPutAside).parallel((_) async* {
    if (ctx.current is RenewalAsking) {
      yield (_) => const RenewalAsk.putAside();
    }
  });
  renewalLooked(ctx);
  return ctx.read(unlock) is UnlockOpened
      ? const RenewalAsk.due()
      : const RenewalAsk.idle();
});

extension on StoreAcc<RenewalAsk> {
  Stream<Edit<RenewalAsk>> _looking() async* {
    final held = read(session);
    final talking = read(vault);
    if (current is! RenewalDue ||
        held is! SessionSignedIn ||
        talking == null ||
        read(reach) is! ReachReachable) {
      return;
    }
    try {
      final due =
          held.material.isFormer &&
          read(renewing) == Standing.current &&
          await talking.takesPresentKeys();
      if (current is RenewalDue) {
        yield (_) => due ? const RenewalAsk.asking() : const RenewalAsk.held();
      }
    } on VaultFailure catch (failure) {
      if (failure.problem == VaultProblem.unreachable) {
        reachObserved(this, Reach.unreachable(failure.reason));
      }
    }
  }

  Stream<Edit<RenewalAsk>> _giving() async* {
    final held = read(session);
    final talking = read(vault);
    if (current case RenewalAsking(:final words)
        when held is SessionSignedIn && talking != null) {
      final keys = read(cipher);
      switch (PhraseResult.parse(words)) {
        case PhraseRefused(:final problem):
          yield (_) => RenewalAsk.asking(words: words, error: problem.refusal);
        case PhraseAccepted(:final phrase):
          final secrets = await keys.ownSecretsOf(phrase, held.material);
          if (secrets == null) {
            yield (_) => RenewalAsk.asking(
              words: words,
              error: Answer.notTheAccounts.said,
            );
            return;
          }
          yield (_) => const RenewalAsk.giving();
          try {
            sessionKept(
              this,
              await AccountRotation(
                vault: talking,
                keys: keys,
                secrets: secrets,
                cutOffId: () => VaultEntry.mintId(read(randomness)),
              ).moved(await withPresentKey(held)),
            );
            entriesReread(this);
            devicesRead(this);
            yield (_) => const RenewalAsk.held();
          } on UnsealableKey catch (_) {
            yield (_) =>
                RenewalAsk.asking(words: words, error: UnsealableKey.reason);
          } on ShareRefusal catch (refusal) {
            yield (_) => RenewalAsk.asking(words: words, error: refusal.reason);
          } on VaultFailure catch (failure) {
            yield (_) => RenewalAsk.asking(words: words, error: failure.reason);
          } on Object catch (error) {
            yield (_) => RenewalAsk.asking(
              words: words,
              error: CallFailure.unforeseen(error),
            );
          }
      }
    }
  }
}
