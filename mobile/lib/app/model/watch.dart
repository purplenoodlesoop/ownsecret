import "dart:async";

import "package:flutter/widgets.dart";
import "package:freezed_annotation/freezed_annotation.dart";

part "watch.freezed.dart";

@freezed
abstract class Watch with _$Watch {
  const factory Watch({
    DateTime? left,
    Duration? away,
    @Default(true) bool unfocusedIsAway,
  }) = _Watch;

  const Watch._();

  Stream<Duration> after(
    StreamIterator<(AppLifecycleState, DateTime)> states,
  ) async* {
    if (await states.moveNext()) {
      final (state, at) = states.current;
      final next = saw(state, at);
      if (next.away case final away?) {
        yield away;
      }
      yield* next.after(states);
    }
  }

  Watch saw(AppLifecycleState state, DateTime at) => switch (state) {
    AppLifecycleState.resumed => Watch(
      away: left == null ? null : at.difference(left!),
      unfocusedIsAway: unfocusedIsAway,
    ),
    AppLifecycleState.inactive when !unfocusedIsAway => Watch(
      left: left,
      unfocusedIsAway: unfocusedIsAway,
    ),
    AppLifecycleState.inactive ||
    AppLifecycleState.hidden ||
    AppLifecycleState.paused ||
    AppLifecycleState.detached => Watch(
      left: left ?? at,
      unfocusedIsAway: unfocusedIsAway,
    ),
  };
}
