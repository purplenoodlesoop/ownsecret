import "dart:async";

import "package:flutter/foundation.dart";
import "package:flutter/widgets.dart";
import "package:ownsecret/app/model/watch.dart";

abstract interface class Foregrounds {
  Stream<Duration> get resumed;

  Future<void> close();
}

final class PlatformForegrounds implements Foregrounds {
  factory PlatformForegrounds() => PlatformForegrounds._(
    StreamController<(AppLifecycleState, DateTime)>(),
    StreamController<Duration>.broadcast(),
  );

  PlatformForegrounds._(this._states, this._away)
    : _reading = PlatformForegrounds.absences(_states.stream).listen(_away.add),
      _listener = AppLifecycleListener(
        onStateChange: (state) => _states.add((state, DateTime.now())),
      );

  final StreamController<(AppLifecycleState, DateTime)> _states;
  final StreamController<Duration> _away;
  final StreamSubscription<Duration> _reading;
  final AppLifecycleListener _listener;

  static Stream<Duration> absences(
    Stream<(AppLifecycleState, DateTime)> states,
  ) => const Watch(unfocusedIsAway: !kIsWeb).after(StreamIterator(states));

  @override
  Stream<Duration> get resumed => _away.stream;

  @override
  Future<void> close() async {
    _listener.dispose();
    await _states.close();
    await _reading.cancel();
    await _away.close();
  }
}
