// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'entry_content.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

EntryText _$EntryTextFromJson(Map<String, dynamic> json) => EntryText(
  key: json['key'] as String? ?? "",
  value: json['value'] as String? ?? "",
  shown: json['shown'] as bool? ?? false,
  $type: json['kind'] as String?,
);

Map<String, dynamic> _$EntryTextToJson(EntryText instance) => <String, dynamic>{
  'key': instance.key,
  'value': instance.value,
  'shown': instance.shown,
  'kind': instance.$type,
};

EntryImage _$EntryImageFromJson(Map<String, dynamic> json) => EntryImage(
  key: json['key'] as String? ?? "",
  image: const BytesConverter().fromJson(json['image'] as String),
  $type: json['kind'] as String?,
);

Map<String, dynamic> _$EntryImageToJson(EntryImage instance) =>
    <String, dynamic>{
      'key': instance.key,
      'image': const BytesConverter().toJson(instance.image),
      'kind': instance.$type,
    };

_EntryContent _$EntryContentFromJson(Map<String, dynamic> json) =>
    _EntryContent(
      name: json['name'] as String? ?? "",
      fields: json['fields'] == null
          ? const IListConst<EntryField>([])
          : const EntryFieldsConverter().fromJson(json['fields'] as List),
    );

Map<String, dynamic> _$EntryContentToJson(_EntryContent instance) =>
    <String, dynamic>{
      'name': instance.name,
      'fields': const EntryFieldsConverter().toJson(instance.fields),
    };
