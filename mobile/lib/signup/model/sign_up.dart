import "package:fast_immutable_collections/fast_immutable_collections.dart";
import "package:freezed_annotation/freezed_annotation.dart";
import "package:ownsecret/address/model/pair.dart";
import "package:ownsecret/phrase/model/recovery_phrase.dart";
import "package:ownsecret/phrase/model/wordlist.dart";
import "package:ownsecret/signup/model/new_account.dart";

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
  }) = SignUpReading;

  const factory SignUp.confirming({
    required AddressPair pair,
    required RecoveryPhrase phrase,
    required IList<AskedWord> words,
    NewAccount? asked,
    String? error,
  }) = SignUpConfirming;

  const factory SignUp.creating({
    required AddressPair pair,
    required RecoveryPhrase phrase,
    required IList<AskedWord> words,
  }) = SignUpCreating;

  bool get isAnswered => switch (this) {
    SignUpConfirming(:final words) => words.every(
      (word) => Wordlist.english.holds(word.typed),
    ),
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
    SignUpConfirming(:final pair, :final phrase, :final words, :final asked) =>
      SignUp.confirming(
        pair: pair,
        phrase: phrase,
        asked: asked,
        words: words
            .map((held) => held.position == word.position ? word : held)
            .toIList(),
      ),
    _ => this,
  };

  SignUp unansweredWith(NewAccount asked, String reason) => switch (this) {
    SignUpCreating(:final pair, :final phrase, :final words) =>
      SignUp.confirming(
        pair: pair,
        phrase: phrase,
        words: words,
        asked: asked,
        error: "$reason $goesOn",
      ),
    _ => this,
  };

  static const goesOn =
      "The account may have been made all the same. Keep the words and press "
      "again: it goes on where it stopped.";

  SignUp refusedWith(String reason) => switch (this) {
    SignUpAsking(:final email, :final server) => SignUp.asking(
      email: email,
      server: server,
      error: reason,
    ),
    SignUpChecking(:final email, :final server) => SignUp.asking(
      email: email,
      server: server,
      error: reason,
    ),
    SignUpConfirming(:final pair, :final phrase, :final words, :final asked) =>
      SignUp.confirming(
        pair: pair,
        phrase: phrase,
        words: words,
        asked: asked,
        error: reason,
      ),
    SignUpCreating(:final pair) => SignUp.asking(
      email: pair.email.text,
      server: pair.server.text,
      error: reason,
    ),
    SignUpReading() => this,
  };
}

extension WordsBack on RecoveryPhrase {
  bool cameBack(IList<AskedWord> asked) => asked.every(
    (word) => word.typed.trim().toLowerCase() == words[word.position],
  );
}
