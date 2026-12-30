import "dart:async";
import "dart:ui";

import "package:flutter/foundation.dart";
import "package:flutter/widgets.dart";
import "package:ownsecret/app/model/watch.dart";

abstract interface class Foregrounds {
  Stream<Duration> get resumed;

  Stream<Completer<void>> get exits;

  Future<void> close();
}

final class PlatformForegrounds implements Foregrounds {
  factory PlatformForegrounds() => PlatformForegrounds._(
    StreamController<(AppLifecycleState, DateTime)>(),
    StreamController<Duration>.broadcast(),
    StreamController<Completer<void>>.broadcast(),
  );

  PlatformForegrounds._(this._states, this._away, this._exits)
    : _reading = PlatformForegrounds.absences(_states.stream).listen(_away.add),
      _listener = AppLifecycleListener(
        onStateChange: (state) => _states.add((state, DateTime.now())),
        onExitRequested: () => PlatformForegrounds._leaving(_exits),
      );

  final StreamController<(AppLifecycleState, DateTime)> _states;
  final StreamController<Duration> _away;
  final StreamController<Completer<void>> _exits;
  final StreamSubscription<Duration> _reading;
  final AppLifecycleListener _listener;

  static Stream<Duration> absences(
    Stream<(AppLifecycleState, DateTime)> states,
  ) => const Watch(unfocusedIsAway: !kIsWeb).after(StreamIterator(states));

  static Future<AppExitResponse> _leaving(
    StreamController<Completer<void>> exits,
  ) async {
    if (exits.hasListener) {
      final ready = Completer<void>();
      exits.add(ready);
      await ready.future;
    }
    return AppExitResponse.exit;
  }

  @override
  Stream<Duration> get resumed => _away.stream;

  @override
  Stream<Completer<void>> get exits => _exits.stream;

  @override
  Future<void> close() async {
    _listener.dispose();
    await _states.close();
    await _reading.cancel();
    await _away.close();
    await _exits.close();
  }
}
