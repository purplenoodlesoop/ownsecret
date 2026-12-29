import "dart:convert";

import "package:fast_immutable_collections/fast_immutable_collections.dart";
import "package:freezed_annotation/freezed_annotation.dart";
import "package:ownsecret/cipher/model/bytes.dart";

part "entry_content.freezed.dart";
part "entry_content.g.dart";

@Freezed(unionKey: "kind", fallbackUnion: "default")
sealed class EntryField with _$EntryField {
  @FreezedUnionValue("text")
  const factory EntryField({
    @Default("") String key,
    @Default("") String value,
    @Default(false) bool shown,
  }) = EntryText;

  @FreezedUnionValue("image")
  const factory EntryField.image({
    @Default("") String key,
    @BytesConverter() required Bytes image,
  }) = EntryImage;

  factory EntryField.fromJson(Map<String, Object?> json) =>
      _$EntryFieldFromJson(json);
}

@freezed
abstract class EntryContent with _$EntryContent {
  const factory EntryContent({
    @Default("") String name,
    @EntryFieldsConverter()
    @Default(IListConst<EntryField>([]))
    IList<EntryField> fields,
  }) = _EntryContent;

  factory EntryContent.fromJson(Map<String, Object?> json) =>
      _$EntryContentFromJson(json);

  const EntryContent._();

  static const blank = EntryContent(
    fields: IListConst<EntryField>([EntryField()]),
  );

  List<int> get plain => utf8.encode(jsonEncode(toJson()));
}

class EntryFieldsConverter
    extends JsonConverter<IList<EntryField>, List<Object?>> {
  const EntryFieldsConverter();

  @override
  IList<EntryField> fromJson(List<Object?> json) =>
      json.whereType<Map<String, Object?>>().map(EntryField.fromJson).toIList();

  @override
  List<Object?> toJson(IList<EntryField> object) =>
      object.map((field) => field.toJson()).toList();
}
