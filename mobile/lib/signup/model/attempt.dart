import "package:freezed_annotation/freezed_annotation.dart";
import "package:ownsecret/signup/model/new_account.dart";

part "attempt.freezed.dart";

@freezed
abstract class Attempt with _$Attempt {
  const factory Attempt(
    NewAccount wanted, {
    @Default(Attempt.firstWait) Duration wait,
  }) = _Attempt;

  const Attempt._();

  static const firstWait = Duration(seconds: 5);

  static const longestWait = Duration(minutes: 1);

  Attempt get next =>
      copyWith(wait: wait * 2 > longestWait ? longestWait : wait * 2);
}
