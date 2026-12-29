import "package:fast_immutable_collections/fast_immutable_collections.dart";
import "package:flutter/widgets.dart";
import "package:flutter_caffeine/flutter_caffeine.dart";
import "package:freezed_annotation/freezed_annotation.dart";
import "package:ownsecret/cipher/model/entry_content.dart";
import "package:ownsecret/entries/model/draft.dart";
import "package:ownsecret/entries/model/mask.dart";
import "package:ownsecret/entries/store/draft.dart";
import "package:ownsecret/entries/store/open.dart";
import "package:ownsecret/entries/store/reveal.dart";

part "value_editors.freezed.dart";

final class MaskedValueController extends TextEditingController {
  MaskedValueController({required this.field, required super.text});

  final int field;

  @override
  TextSpan buildTextSpan({
    required BuildContext context,
    TextStyle? style,
    required bool withComposing,
  }) =>
      !context.state(openEntryShared) &&
          (context.state(revealedField) == field ||
              context.state(draft).shows(field))
      ? super.buildTextSpan(
          context: context,
          style: style,
          withComposing: withComposing,
        )
      : TextSpan(style: style, text: text.masked);
}

typedef ValueEditor = ({
  MaskedValueController controller,
  int loads,
  int revision,
});

@freezed
abstract class ValueEditors with _$ValueEditors {
  const factory ValueEditors({
    @Default(IMapConst<int, ValueEditor>({})) IMap<int, ValueEditor> editors,
  }) = _ValueEditors;

  const ValueEditors._();

  MaskedValueController of(DraftField field) =>
      editors[field.id]?.controller ??
      (throw StateError("No editor follows field ${field.id}."));

  ValueEditors followed(EntryDraft edited) => ValueEditors(
    editors: edited.fields
        .where((field) => field.body is EntryText)
        .fold(
          editors,
          (held, field) => held.add(
            field.id,
            _following(held[field.id], field, edited.loads),
          ),
        ),
  );

  void close() {
    for (final editor in editors.values) {
      editor.controller.dispose();
    }
  }

  static ValueEditor _following(
    ValueEditor? editor,
    DraftField field,
    int loads,
  ) {
    if (editor == null) {
      return (
        controller: MaskedValueController(field: field.id, text: field.value),
        loads: loads,
        revision: field.revision,
      );
    }
    if (editor.loads == loads && editor.revision == field.revision) {
      return editor;
    }
    editor.controller.text = field.value;
    return (
      controller: editor.controller,
      loads: loads,
      revision: field.revision,
    );
  }
}
