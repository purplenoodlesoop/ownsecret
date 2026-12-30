import "dart:async";

import "package:ownsecret/app/network.dart";

final class TestNetwork implements Network {
  final _changed = StreamController<void>.broadcast();

  @override
  Stream<void> get changed => _changed.stream;

  void change() => _changed.add(null);
}
