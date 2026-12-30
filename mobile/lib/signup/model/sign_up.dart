import "package:fast_immutable_collections/fast_immutable_collections.dart";
import "package:freezed_annotation/freezed_annotation.dart";
import "package:ownsecret/address/model/pair.dart";
import "package:ownsecret/phrase/model/recovery_phrase.dart";
import "package:ownsecret/phrase/model/wordlist.dart";
import "package:ownsecret/signup/model/new_account.dart";
import "package:ownsecret/signup/model/setback.dart";

part "sign_up.freezed.dart";

@freezed
abstract class AskedWord with _$AskedWord {
  const factory AskedWord({required int position, @Default("") String typed}) =
      _AskedWord;
}

@freezed
sealed class SignUp with _$SignUp {
  const SignUp._();

  const factory SignUp.asking({
    @Default("") String email,
    @Default("") String server,
    String? error,
  }) = SignUpAsking;

  const factory SignUp.checking({
    required String email,
    required String server,
  }) = SignUpChecking;

  const factory SignUp.reading({
    required AddressPair pair,
    required RecoveryPhrase phrase,
    NewAccount? asked,
  }) = SignUpReading;

  const factory SignUp.confirming({
    required AddressPair pair,
    required RecoveryPhrase phrase,
    required IList<AskedWord> words,
    NewAccount? asked,
    Setback? setback,
  }) = SignUpConfirming;

  const factory SignUp.creating({
    required AddressPair pair,
    required RecoveryPhrase phrase,
    required IList<AskedWord> words,
    NewAccount? asked,
  }) = SignUpCreating;

  const factory SignUp.goingOn({required NewAccount asked, Setback? setback}) =
      SignUpGoingOn;

  NewAccount? get wanted => switch (this) {
    SignUpReading(:final asked) ||
    SignUpConfirming(:final asked) ||
    SignUpCreating(:final asked) => asked,
    SignUpGoingOn(:final asked) => asked,
    SignUpAsking() || SignUpChecking() => null,
  };

  bool wants(NewAccount account) =>
      wanted?.request.idempotencyKey == account.request.idempotencyKey;

  AddressPair? get begunFor => switch (this) {
    SignUpReading(:final pair) ||
    SignUpConfirming(:final pair) ||
    SignUpCreating(:final pair) => pair,
    SignUpGoingOn(:final asked) => asked.pair,
    SignUpAsking() || SignUpChecking() => null,
  };

  Setback? get metWith => switch (this) {
    SignUpConfirming(:final setback) ||
    SignUpGoingOn(:final setback) => setback,
    SignUpAsking() ||
    SignUpChecking() ||
    SignUpReading() ||
    SignUpCreating() => null,
  };

  bool get isAnswered => switch (this) {
    SignUpConfirming(:final words) => words.every(
      (word) => Wordlist.english.holds(word.typed),
    ),
    SignUpGoingOn() => true,
    _ => false,
  };

  SignUp withEmail(String text) => switch (this) {
    SignUpAsking(:final server) => SignUp.asking(email: text, server: server),
    _ => this,
  };

  SignUp withServer(String text) => switch (this) {
    SignUpAsking(:final email) => SignUp.asking(email: email, server: text),
    _ => this,
  };

  SignUp withWord(AskedWord word) => switch (this) {
    final SignUpConfirming now => now.copyWith(
      setback: now.setback is SetbackOtherWords ? null : now.setback,
      words: now.words
          .map((held) => held.position == word.position ? word : held)
          .toIList(),
    ),
    _ => this,
  };

  SignUp get readAgain => switch (this) {
    SignUpConfirming(:final pair, :final phrase, :final asked) =>
      SignUp.reading(pair: pair, phrase: phrase, asked: asked),
    _ => this,
  };

  SignUp get trying => switch (this) {
    SignUpConfirming(:final pair, :final phrase, :final words, :final asked) =>
      SignUp.creating(pair: pair, phrase: phrase, words: words, asked: asked),
    final SignUpGoingOn now => now.copyWith(setback: null),
    _ => this,
  };

  SignUp keeping(NewAccount account) => switch (this) {
    final SignUpCreating now => now.copyWith(asked: account),
    _ => this,
  };

  SignUp metBy(Setback setback) => switch (this) {
    SignUpCreating(:final pair, :final phrase, :final words, :final asked) =>
      SignUp.confirming(
        pair: pair,
        phrase: phrase,
        words: words,
        asked: setback is SetbackLasting ? null : asked,
        setback: setback,
      ),
    final SignUpConfirming now => now.copyWith(
      asked: setback is SetbackLasting ? null : now.asked,
      setback: setback,
    ),
    final SignUpReading now when setback is SetbackLasting => now.copyWith(
      asked: null,
    ),
    final SignUpGoingOn now => now.copyWith(setback: setback),
    _ => this,
  };

  SignUp get givenUp => switch (begunFor) {
    null => this,
    AddressPair(:final email, :final server) => SignUp.asking(
      email: email.text,
      server: server.text,
    ),
  };

  SignUp refusedWith(String reason) => switch (this) {
    SignUpAsking(:final email, :final server) ||
    SignUpChecking(
      :final email,
      :final server,
    ) => SignUp.asking(email: email, server: server, error: reason),
    _ => this,
  };
}

extension WordsBack on RecoveryPhrase {
  bool cameBack(IList<AskedWord> asked) => asked.every(
    (word) => word.typed.trim().toLowerCase() == words[word.position],
  );
}
