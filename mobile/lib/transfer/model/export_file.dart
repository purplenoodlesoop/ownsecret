import "dart:convert";

import "package:fast_immutable_collections/fast_immutable_collections.dart";
import "package:freezed_annotation/freezed_annotation.dart";
import "package:ownsecret/cipher/model/bytes.dart";

part "export_file.freezed.dart";
part "export_file.g.dart";

@freezed
abstract class ExportedEntry with _$ExportedEntry {
  const factory ExportedEntry({
    required String id,
    @BytesConverter() required Bytes sealedEntryKey,
    @BytesConverter() required Bytes sealedContent,
  }) = _ExportedEntry;

  factory ExportedEntry.fromJson(Map<String, Object?> json) =>
      _$ExportedEntryFromJson(json);
}

@freezed
abstract class ExportFile with _$ExportFile {
  const factory ExportFile({
    @Default(ExportFile.currentFormat) String format,
    @Default(ExportFile.currentVersion) int version,
    @ExportedEntriesConverter()
    @Default(IListConst<ExportedEntry>([]))
    IList<ExportedEntry> entries,
  }) = _ExportFile;

  factory ExportFile.fromJson(Map<String, Object?> json) =>
      _$ExportFileFromJson(json);

  const ExportFile._();

  bool get isFormer => version == formerVersion;

  static const currentFormat = "ownsecret.export";

  static const formerVersion = 1;

  static const currentVersion = 2;

  static ExportFile? read(List<int> bytes) {
    try {
      final decoded = jsonDecode(utf8.decode(bytes));
      if (decoded is! Map<String, Object?>) {
        return null;
      }
      final file = ExportFile.fromJson(decoded);
      return file.format == currentFormat &&
              (file.version == currentVersion || file.version == formerVersion)
          ? file
          : null;
    } on Object catch (_) {
      return null;
    }
  }

  static String nameAt(DateTime at) =>
      "ownsecret-${at.year.toString().padLeft(4, "0")}"
      "${at.month.toString().padLeft(2, "0")}"
      "${at.day.toString().padLeft(2, "0")}"
      "-${at.hour.toString().padLeft(2, "0")}"
      "${at.minute.toString().padLeft(2, "0")}"
      "${at.second.toString().padLeft(2, "0")}.json";

  List<int> get bytes => utf8.encode(jsonEncode(toJson()));
}

class ExportedEntriesConverter
    extends JsonConverter<IList<ExportedEntry>, List<Object?>> {
  const ExportedEntriesConverter();

  @override
  IList<ExportedEntry> fromJson(List<Object?> json) => json
      .whereType<Map<String, Object?>>()
      .map(ExportedEntry.fromJson)
      .toIList();

  @override
  List<Object?> toJson(IList<ExportedEntry> object) =>
      object.map((entry) => entry.toJson()).toList();
}
