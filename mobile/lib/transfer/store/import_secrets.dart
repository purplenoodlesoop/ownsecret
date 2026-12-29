import "package:caffeine/caffeine.dart";
import "package:ownsecret/transfer/store/transfer.dart";

final importPhrase = Store<String>.accum((ctx) {
  ctx
    ..on(importPhraseTyped).set((typed) => typed)
    ..on(importSecretGiven).set((_) => "")
    ..on(importAbandoned).set((_) => "");
  return "";
});

final importPassword = Store<String>.accum((ctx) {
  ctx
    ..on(importPasswordTyped).set((typed) => typed)
    ..on(importSecretGiven).set((_) => "")
    ..on(importAbandoned).set((_) => "");
  return "";
});
