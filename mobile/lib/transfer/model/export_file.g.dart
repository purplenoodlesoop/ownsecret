// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'export_file.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ExportedEntry _$ExportedEntryFromJson(Map<String, dynamic> json) =>
    _ExportedEntry(
      id: json['id'] as String,
      sealedEntryKey: const BytesConverter().fromJson(
        json['sealedEntryKey'] as String,
      ),
      sealedContent: const BytesConverter().fromJson(
        json['sealedContent'] as String,
      ),
    );

Map<String, dynamic> _$ExportedEntryToJson(_ExportedEntry instance) =>
    <String, dynamic>{
      'id': instance.id,
      'sealedEntryKey': const BytesConverter().toJson(instance.sealedEntryKey),
      'sealedContent': const BytesConverter().toJson(instance.sealedContent),
    };

_ExportFile _$ExportFileFromJson(Map<String, dynamic> json) => _ExportFile(
  format: json['format'] as String? ?? ExportFile.currentFormat,
  version: (json['version'] as num?)?.toInt() ?? ExportFile.currentVersion,
  entries: json['entries'] == null
      ? const IListConst<ExportedEntry>([])
      : const ExportedEntriesConverter().fromJson(json['entries'] as List),
);

Map<String, dynamic> _$ExportFileToJson(_ExportFile instance) =>
    <String, dynamic>{
      'format': instance.format,
      'version': instance.version,
      'entries': const ExportedEntriesConverter().toJson(instance.entries),
    };
