final class Remembered<T> {
  Remembered(this._ask);

  final Future<T> Function() _ask;

  Future<T>? _asked;

  Future<T> call() => _asked ??= _asking();

  Future<T> _asking() async {
    try {
      return await Future(_ask);
    } on Object {
      _asked = null;
      rethrow;
    }
  }
}
