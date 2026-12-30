extension SideBySide<T> on Iterable<T> {
  static const atOnce = 8;

  Future<void> eachOf(Future<bool> Function(T one) act) {
    final left = iterator;
    return Future.wait(List.generate(atOnce, (_) => left._drawn(act)));
  }
}

extension<T> on Iterator<T> {
  Future<void> _drawn(Future<bool> Function(T one) act) async {
    while (moveNext()) {
      if (!await act(current)) {
        return;
      }
    }
  }
}
