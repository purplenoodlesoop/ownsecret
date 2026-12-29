import "package:caffeine/caffeine.dart";
import "package:ownsecret/cipher/store/cipher.dart";
import "package:ownsecret/phrase/model/ownership.dart";
import "package:ownsecret/phrase/model/recognition.dart";
import "package:ownsecret/phrase/model/recovery_phrase.dart";
import "package:ownsecret/session/model/session.dart";
import "package:ownsecret/session/store/session.dart";

final phraseCheckTyped = Event<String>();

final phraseCheckSubmitted = Event<void>();

final phraseCheckLeft = Event<void>();

final recognition = Store<Recognition>.accum((ctx) {
  ctx.on(phraseCheckTyped).set((text) => ctx.current.withWords(text));
  ctx.on(phraseCheckLeft).set((_) => const Recognition());
  ctx.on(phraseCheckSubmitted).drop((_) => ctx._answer());
  ctx.on(session).parallel((held) async* {
    if (held is! SessionSignedIn) {
      yield (_) => const Recognition();
    }
  });
  return const Recognition();
});

extension on StoreAcc<Recognition> {
  Stream<Edit<Recognition>> _answer() async* {
    final held = read(session);
    if (held is! SessionSignedIn) {
      return;
    }
    final words = current.words;
    final given = switch (PhraseResult.parse(words)) {
      PhraseRefused() => Answer.notTheAccounts,
      PhraseAccepted(:final phrase) =>
        await read(cipher).ownSecretsOf(phrase, held.material) == null
            ? Answer.notTheAccounts
            : Answer.theAccounts,
    };
    if (current.words == words) {
      yield (now) => now.answered(given);
    }
  }
}
