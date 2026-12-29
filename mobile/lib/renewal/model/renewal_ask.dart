import "package:freezed_annotation/freezed_annotation.dart";

part "renewal_ask.freezed.dart";

@freezed
sealed class RenewalAsk with _$RenewalAsk {
  const factory RenewalAsk.idle() = RenewalIdle;

  const factory RenewalAsk.due() = RenewalDue;

  const factory RenewalAsk.asking({@Default("") String words, String? error}) =
      RenewalAsking;

  const factory RenewalAsk.giving() = RenewalGiving;

  const factory RenewalAsk.putAside() = RenewalPutAside;

  const factory RenewalAsk.held() = RenewalHeld;

  const RenewalAsk._();

  bool get shown => switch (this) {
    RenewalAsking() || RenewalGiving() => true,
    RenewalIdle() ||
    RenewalDue() ||
    RenewalPutAside() ||
    RenewalHeld() => false,
  };

  RenewalAsk withWords(String text) => switch (this) {
    RenewalAsking() => RenewalAsk.asking(words: text),
    RenewalIdle() ||
    RenewalDue() ||
    RenewalGiving() ||
    RenewalPutAside() ||
    RenewalHeld() => this,
  };
}
