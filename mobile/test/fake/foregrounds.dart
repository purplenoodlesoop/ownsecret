import "dart:async";

import "package:flutter/foundation.dart";
import "package:ownsecret/app/foregrounds.dart";

final class TestForegrounds implements Foregrounds {
  final _resumed = StreamController<Duration>.broadcast();

  final _left = StreamController<void>.broadcast();

  final ValueNotifier<bool> _isHidden = ValueNotifier(false);

  final _exits = StreamController<Completer<void>>.broadcast();

  @override
  Stream<Duration> get resumed => _resumed.stream;

  @override
  Stream<void> get left => _left.stream;

  @override
  bool get isHidden => _isHidden.value;

  @override
  bool get isResting => _isHidden.value;

  @override
  Stream<Completer<void>> get exits => _exits.stream;

  Future<void> exit() {
    final ready = Completer<void>();
    _exits.add(ready);
    return ready.future;
  }

  void leave() {
    _isHidden.value = true;
    _left.add(null);
  }

  void resume({Duration away = Duration.zero}) {
    _isHidden.value = false;
    if (!_resumed.isClosed) {
      _resumed.add(away);
    }
  }

  @override
  Future<void> close() async {
    await _resumed.close();
    await _left.close();
    await _exits.close();
  }
}
