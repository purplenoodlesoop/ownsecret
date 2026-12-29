import "package:fast_immutable_collections/fast_immutable_collections.dart";
import "package:freezed_annotation/freezed_annotation.dart";
import "package:ownsecret/cipher/model/bytes.dart";
import "package:ownsecret/cipher/model/entry_content.dart";
import "package:ownsecret/entries/model/image_place.dart";
import "package:ownsecret/fill/model/login_fields.dart";

part "draft.freezed.dart";

@freezed
abstract class DraftField with _$DraftField {
  const factory DraftField({
    required int id,
    @Default(EntryField()) EntryField body,
    @Default(0) int revision,
  }) = _DraftField;

  const DraftField._();

  String get key => body.key;

  String get value => switch (body) {
    EntryText(:final value) => value,
    EntryImage() => "",
  };
}

@freezed
abstract class EntryDraft with _$EntryDraft {
  const factory EntryDraft({
    required String name,
    required IList<DraftField> fields,
    required EntryContent saved,
    required bool written,
    required int nextField,
    required int loads,
  }) = _EntryDraft;

  const EntryDraft._();

  factory EntryDraft.of(EntryContent content, {int loads = 0}) => EntryDraft(
    name: content.name,
    fields: IList<DraftField>(
      content.fields.indexed.map((row) => DraftField(id: row.$1, body: row.$2)),
    ),
    saved: content,
    written: true,
    nextField: content.fields.length,
    loads: loads,
  );

  factory EntryDraft.fresh() =>
      EntryDraft.of(EntryContent.blank).copyWith(written: false);

  EntryContent get content => EntryContent(
    name: name,
    fields: fields.map((field) => field.body).toIList(),
  );

  bool shows(int id) => fields.any(
    (field) => switch (field.body) {
      EntryText(:final shown) => shown && field.id == id,
      EntryImage() => false,
    },
  );

  bool get changed => content != saved;

  bool get unsaved => !written || changed;

  EntryDraft named(String typed) => copyWith(name: typed);

  EntryDraft keyed(int id, String typed) => _mapping(
    id,
    (field) => field.copyWith(body: field.body.copyWith(key: typed)),
  );

  EntryDraft valued(int id, String typed) =>
      _mapping(id, (field) => field.copyWith(body: field.body.valued(typed)));

  EntryDraft generatedInto(int id, String generated) => _mapping(
    id,
    (field) => field.copyWith(
      body: field.body.valued(generated),
      revision: field.revision + 1,
    ),
  );

  EntryDraft get grown => _growing(const EntryField());

  EntryDraft get grownWithWebsite =>
      _growing(const EntryField(key: LoginFields.websiteKey, shown: true));

  EntryDraft grownWith(Bytes image) => _growing(EntryField.image(image: image));

  EntryDraft imaged(ImagePlace place, Bytes image) => switch (place) {
    ImageAdded() => grownWith(image),
    ImageReplacing(:final field) => _mapping(
      field,
      (held) => held.copyWith(body: held.body.pictured(image)),
    ),
  };

  EntryDraft without(int id) =>
      copyWith(fields: fields.where((field) => field.id != id).toIList());

  EntryDraft keptAs(EntryContent kept) => copyWith(saved: kept, written: true);

  EntryDraft _growing(EntryField body) => copyWith(
    fields: fields.add(DraftField(id: nextField, body: body)),
    nextField: nextField + 1,
  );

  EntryDraft _mapping(int id, DraftField Function(DraftField) change) =>
      copyWith(
        fields: fields
            .map((field) => field.id == id ? change(field) : field)
            .toIList(),
      );
}

extension on EntryField {
  EntryField valued(String typed) => switch (this) {
    final EntryText text => text.copyWith(value: typed),
    final EntryImage image => image,
  };

  EntryField pictured(Bytes taken) => switch (this) {
    final EntryText text => text,
    final EntryImage image => image.copyWith(image: taken),
  };
}
