import "dart:io";

import "package:file_selector/file_selector.dart";
import "package:flutter/foundation.dart";
import "package:path_provider/path_provider.dart";
import "package:share_plus/share_plus.dart";

abstract interface class ExportTarget {
  Future<bool> hand({required String fileName, required List<int> bytes});
}

abstract interface class ImportSource {
  Future<List<int>?> pick();
}

final class PlatformExportTarget implements ExportTarget {
  const PlatformExportTarget();

  static const _exports = XTypeGroup(
    label: "OwnSecret export",
    extensions: ["json"],
    uniformTypeIdentifiers: ["public.json"],
    mimeTypes: [_jsonType],
  );

  static const _jsonType = "application/json";

  static bool hasShareSheet(TargetPlatform platform) => switch (platform) {
    TargetPlatform.android ||
    TargetPlatform.iOS ||
    TargetPlatform.macOS => true,
    TargetPlatform.linux ||
    TargetPlatform.windows ||
    TargetPlatform.fuchsia => false,
  };

  @override
  Future<bool> hand({
    required String fileName,
    required List<int> bytes,
  }) async {
    if (kIsWeb) {
      await SharePlus.instance.share(
        ShareParams(
          files: [
            XFile.fromData(
              Uint8List.fromList(bytes),
              name: fileName,
              mimeType: _jsonType,
            ),
          ],
          fileNameOverrides: [fileName],
        ),
      );
      return true;
    }
    if (!hasShareSheet(defaultTargetPlatform)) {
      final where = await getSaveLocation(
        suggestedName: fileName,
        acceptedTypeGroups: const [_exports],
      );
      if (where == null) {
        return false;
      }
      await File(where.path).writeAsBytes(bytes, flush: true);
      return true;
    }
    final handed = File("${(await getTemporaryDirectory()).path}/$fileName");
    await handed.writeAsBytes(bytes, flush: true);
    await SharePlus.instance.share(
      ShareParams(files: [XFile(handed.path)], fileNameOverrides: [fileName]),
    );
    return true;
  }
}

final class PlatformImportSource implements ImportSource {
  const PlatformImportSource();

  @override
  Future<List<int>?> pick() async {
    final picked = await openFile();
    return picked == null ? null : await picked.readAsBytes();
  }
}
