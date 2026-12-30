import "dart:async";

import "package:freezed_annotation/freezed_annotation.dart";
import "package:ownsecret/client/store/connection.dart";
import "package:ownsecret/session/model/session.dart";

part "finishing.freezed.dart";

@freezed
abstract class Lingering with _$Lingering {
  const factory Lingering({
    required SessionSignedIn session,
    required Connection connection,
  }) = _Lingering;
}

@freezed
sealed class Finishing with _$Finishing {
  const factory Finishing.quiet() = FinishingQuiet;

  const factory Finishing.working({
    required int underWay,
    required Completer<void> done,
    Lingering? held,
  }) = FinishingWorking;

  const Finishing._();

  static const limit = Duration(seconds: 20);

  Lingering? get lingering => switch (this) {
    FinishingQuiet() => null,
    FinishingWorking(:final held) => held,
  };

  Future<void> get over => switch (this) {
    FinishingQuiet() => Future.value(),
    FinishingWorking(:final done) => done.future,
  };

  Finishing get begun => switch (this) {
    FinishingQuiet() => Finishing.working(underWay: 1, done: Completer()),
    final FinishingWorking now => now.copyWith(underWay: now.underWay + 1),
  };

  Finishing get ended => switch (this) {
    FinishingWorking(:final underWay) && final FinishingWorking now
        when underWay > 1 =>
      now.copyWith(underWay: underWay - 1),
    FinishingQuiet() || FinishingWorking() => const Finishing.quiet(),
  };

  Finishing holding(Lingering held) => switch (this) {
    FinishingQuiet() => this,
    final FinishingWorking now => now.copyWith(held: held),
  };

  Finishing lettingGo(Lingering held) => switch (this) {
    final FinishingWorking now when identical(now.held, held) => now.copyWith(
      held: null,
    ),
    FinishingQuiet() || FinishingWorking() => this,
  };
}
