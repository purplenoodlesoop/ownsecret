import "package:flutter/foundation.dart";
import "package:ownsecret/transfer/model/target.dart";

final class MemoryExportTarget implements ExportTarget {
  MemoryExportTarget({this.takes = true});

  final bool takes;

  final ValueNotifier<({String fileName, List<int> bytes})?> handed =
      ValueNotifier(null);

  @override
  Future<bool> hand({
    required String fileName,
    required List<int> bytes,
  }) async {
    if (!takes) {
      return false;
    }
    handed.value = (fileName: fileName, bytes: bytes);
    return true;
  }
}

final class MemoryImportSource implements ImportSource {
  final ValueNotifier<List<int>?> picked = ValueNotifier(null);

  @override
  Future<List<int>?> pick() async => picked.value;
}
