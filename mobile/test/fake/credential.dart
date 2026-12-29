import "dart:async";

import "package:ownsecret/unlock/model/platform_credential.dart";

final class AskedCredential implements PlatformCredential {
  final _asked = <Completer<bool>>[];

  int get waiting => _asked.where((one) => !one.isCompleted).length;

  int get askings => _asked.length;

  void answer({required bool given}) =>
      _asked.firstWhere((one) => !one.isCompleted).complete(given);

  @override
  Future<bool> offered() async => true;

  @override
  Future<bool> ask(String reason) {
    final asking = Completer<bool>();
    _asked.add(asking);
    return asking.future;
  }
}
