import "dart:async";

final class Wakes {
  final _told = StreamController<void>.broadcast();

  bool get over => _told.isClosed;

  void wake() {
    if (!over) {
      _told.add(null);
    }
  }

  Future<void> pause(Duration wait, {required bool isHidden}) async {
    if (over) {
      return;
    }
    final woken = _told.stream.first.then((_) {}, onError: (Object _) {});
    await (isHidden ? woken : woken.timeout(wait, onTimeout: () {}));
  }

  Future<void> end() => _told.close();
}
