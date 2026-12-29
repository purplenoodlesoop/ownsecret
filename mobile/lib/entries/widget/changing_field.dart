import "dart:async";

import "package:caffeine/caffeine.dart";
import "package:flutter/material.dart";
import "package:flutter_caffeine/flutter_caffeine.dart";
import "package:ownsecret/app/theme.dart";
import "package:ownsecret/app/widget/confirm.dart";
import "package:ownsecret/app/widget/field.dart";
import "package:ownsecret/app/widget/pieces.dart";
import "package:ownsecret/cipher/model/entry_content.dart";
import "package:ownsecret/entries/model/draft.dart";
import "package:ownsecret/entries/store/draft.dart";
import "package:ownsecret/entries/widget/image_field.dart";
import "package:ownsecret/entries/widget/value_field.dart";

class ChangingField extends StatelessWidget {
  const ChangingField({required this.field, required this.loads, super.key});

  final DraftField field;

  final int loads;

  @override
  Widget build(BuildContext context) => Spaced(
    child: Card(
      color: Appearance.of(context).card,
      elevation: 0,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(borderRadius: Rounding.card.all),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 5, 8, 13),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Expanded(
                  child: _KeyField(field: field, loads: loads),
                ),
                _DeleteField(field: field.id),
              ],
            ),
            Padding(
              padding: const EdgeInsets.only(right: 8),
              child: switch (field.body) {
                EntryText() => ValueField(field: field),
                EntryImage(:final image) => ImageField(
                  field: field.id,
                  image: image,
                  isReplaceable: true,
                ),
              },
            ),
          ],
        ),
      ),
    ),
  );
}

class _KeyField extends StatelessWidget {
  const _KeyField({required this.field, required this.loads});

  final DraftField field;

  final int loads;

  @override
  Widget build(BuildContext context) {
    final scope = Caffeine.of(context);
    final words = Theme.of(context).textTheme;
    return Named(
      "Key",
      child: TextFormField(
        key: ValueKey(("key", loads, field.id)),
        initialValue: field.key,
        onChanged: (typed) =>
            draftKeyed(scope, (field: field.id, typed: typed)),
        style: words.bodySmall,
        scrollPadding: FieldLook.scrollPadding(context),
        decoration: InputDecoration(
          isCollapsed: true,
          border: InputBorder.none,
          hintText: "Key",
          hintStyle: words.bodySmall,
        ),
      ),
    );
  }
}

class _DeleteField extends StatelessWidget {
  const _DeleteField({required this.field});

  final int field;

  @override
  Widget build(BuildContext context) => IconButton(
    onPressed: () => unawaited(_shrinking(context)),
    icon: const Icon(Icons.close_rounded),
    iconSize: 18,
    color: Appearance.of(context).soft,
    visualDensity: VisualDensity.compact,
    tooltip: "Delete field",
  );

  Future<void> _shrinking(BuildContext context) async {
    final scope = Caffeine.of(context);
    final agreed = await Confirm.ask(
      context,
      title: "Delete this field?",
      question: "The entry's other fields stay as they are.",
      act: "Delete",
    );
    if (agreed) {
      draftShrank(scope, field);
    }
  }
}
