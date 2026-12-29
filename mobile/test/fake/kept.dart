import "package:flutter/foundation.dart";
import "package:flutter/services.dart";
import "package:flutter_secure_storage_platform_interface/flutter_secure_storage_platform_interface.dart";

final class FakeKeptStore extends FlutterSecureStoragePlatform {
  final _held = <String, ({Map<String, String> options, String value})>{};

  final ValueNotifier<PlatformException?> throwing = ValueNotifier(null);

  final written = <String, Map<String, String>>{};

  String? valueAt(String key) => _held[key]?.value;

  Iterable<String> get keys => _held.keys;

  @override
  Future<bool> containsKey({
    required String key,
    required Map<String, String> options,
  }) async => await read(key: key, options: options) != null;

  @override
  Future<void> delete({
    required String key,
    required Map<String, String> options,
  }) async => _held.remove(key);

  @override
  Future<void> deleteAll({required Map<String, String> options}) async =>
      _held.clear();

  @override
  Future<String?> read({
    required String key,
    required Map<String, String> options,
  }) async {
    final throwing = this.throwing.value;
    if (throwing != null) {
      throw throwing;
    }
    final held = _held[key];
    return held == null || !_alike(held.options, options) ? null : held.value;
  }

  @override
  Future<Map<String, String>> readAll({
    required Map<String, String> options,
  }) async => {
    for (final held in _held.entries)
      if (_alike(held.value.options, options)) held.key: held.value.value,
  };

  @override
  Future<void> write({
    required String key,
    required String value,
    required Map<String, String> options,
  }) async {
    written[key] = options;
    _held[key] = (options: options, value: value);
  }

  void hold({
    required String key,
    required String value,
    required Map<String, String> options,
  }) => _held[key] = (options: options, value: value);

  static bool _alike(Map<String, String> held, Map<String, String> asked) =>
      held.length == asked.length &&
      held.entries.every((one) => asked[one.key] == one.value);
}
