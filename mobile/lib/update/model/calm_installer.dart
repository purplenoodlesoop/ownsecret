import "dart:io";
import "dart:typed_data";

import "package:molt/molt.dart";

final class CalmInstaller extends Installer {
  const CalmInstaller(this._isCalm);

  final Future<bool> Function() _isCalm;

  @override
  Future<bool> install(Uint8List document, File file) async =>
      await _isCalm() && await super.install(document, file);
}
