import "dart:async";

import "package:ownsecret/app/foregrounds.dart";

final class TestForegrounds implements Foregrounds {
  final _resumed = StreamController<Duration>.broadcast();

  @override
  Stream<Duration> get resumed => _resumed.stream;

  void resume({Duration away = Duration.zero}) {
    if (!_resumed.isClosed) {
      _resumed.add(away);
    }
  }

  @override
  Future<void> close() => _resumed.close();
}
