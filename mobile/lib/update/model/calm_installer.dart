import "dart:io";
import "dart:typed_data";

import "package:molt/molt.dart";

final class CalmInstaller extends Installer {
  const CalmInstaller({required this.isCalm, required this.wasAsked});

  final bool Function() isCalm;

  final bool Function() wasAsked;

  @override
  Future<bool> install(Uint8List document, File file) async =>
      (wasAsked() || await unattended()) &&
      isCalm() &&
      await super.install(document, file);
}
