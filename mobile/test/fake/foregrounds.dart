import "dart:async";

import "package:ownsecret/app/foregrounds.dart";

final class TestForegrounds implements Foregrounds {
  final _resumed = StreamController<Duration>.broadcast();

  final _exits = StreamController<Completer<void>>.broadcast();

  @override
  Stream<Duration> get resumed => _resumed.stream;

  @override
  Stream<Completer<void>> get exits => _exits.stream;

  Future<void> exit() {
    final ready = Completer<void>();
    _exits.add(ready);
    return ready.future;
  }

  void resume({Duration away = Duration.zero}) {
    if (!_resumed.isClosed) {
      _resumed.add(away);
    }
  }

  @override
  Future<void> close() async {
    await _resumed.close();
    await _exits.close();
  }
}
