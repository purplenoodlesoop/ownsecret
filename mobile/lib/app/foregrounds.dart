import "dart:async";
import "dart:ui";

import "package:flutter/foundation.dart";
import "package:flutter/widgets.dart";
import "package:ownsecret/app/model/watch.dart";

abstract interface class Foregrounds {
  Stream<Duration> get resumed;

  Stream<void> get left;

  Stream<Completer<void>> get exits;

  bool get isHidden;

  bool get isResting;

  Future<void> close();
}

final class PlatformForegrounds implements Foregrounds {
  factory PlatformForegrounds() => PlatformForegrounds._(
    StreamController<(AppLifecycleState, DateTime)>(),
    StreamController<Duration>.broadcast(),
    StreamController<void>.broadcast(),
    StreamController<Completer<void>>.broadcast(),
  );

  PlatformForegrounds._(this._states, this._away, this._left, this._exits)
    : _reading = PlatformForegrounds.absences(_states.stream).listen(_away.add),
      _listener = AppLifecycleListener(
        onStateChange: (state) => _states.add((state, DateTime.now())),
        onHide: () => PlatformForegrounds._rests ? _left.add(null) : null,
        onExitRequested: () => PlatformForegrounds._leaving(_exits),
      );

  final StreamController<(AppLifecycleState, DateTime)> _states;
  final StreamController<Duration> _away;
  final StreamController<void> _left;
  final StreamController<Completer<void>> _exits;
  final StreamSubscription<Duration> _reading;
  final AppLifecycleListener _listener;

  static bool get _rests =>
      !kIsWeb &&
      (defaultTargetPlatform == TargetPlatform.android ||
          defaultTargetPlatform == TargetPlatform.iOS);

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
  Stream<void> get left => _left.stream;

  @override
  Stream<Completer<void>> get exits => _exits.stream;

  @override
  bool get isHidden => switch (WidgetsBinding.instance.lifecycleState) {
    AppLifecycleState.hidden ||
    AppLifecycleState.paused ||
    AppLifecycleState.detached => true,
    AppLifecycleState.resumed || AppLifecycleState.inactive || null => false,
  };

  @override
  bool get isResting => PlatformForegrounds._rests && isHidden;

  @override
  Future<void> close() async {
    _listener.dispose();
    await _states.close();
    await _reading.cancel();
    await _away.close();
    await _left.close();
    await _exits.close();
  }
}
