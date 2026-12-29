import "dart:async";

import "package:caffeine/caffeine.dart";
import "package:flutter/material.dart";
import "package:flutter_caffeine/flutter_caffeine.dart";
import "package:ownsecret/app/widget/confirm.dart";
import "package:ownsecret/cipher/model/entry_content.dart";
import "package:ownsecret/entries/model/draft.dart";
import "package:ownsecret/entries/store/draft.dart";
import "package:ownsecret/entries/store/open.dart";
import "package:ownsecret/entries/widget/add_field.dart";
import "package:ownsecret/entries/widget/image_field.dart";
import "package:ownsecret/entries/widget/placement.dart";
import "package:ownsecret/entries/widget/value_field.dart";

class FieldRows extends StatelessWidget {
  const FieldRows({super.key});

  @override
  Widget build(BuildContext context) {
    final edited = context.state(draft);
    final shared = context.state(openEntryShared);
    final scope = Caffeine.of(context);
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        TextFormField(
          key: ValueKey(("name", edited.loads)),
          initialValue: edited.name,
          readOnly: shared,
          onChanged: (typed) => draftNamed(scope, typed),
          decoration: const InputDecoration(
            labelText: "Name",
            border: OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: 16),
        for (final field in edited.fields)
          _FieldRow(field: field, readOnly: shared, loads: edited.loads),
        if (!shared) const AddField(),
      ],
    );
  }
}

class _FieldRow extends StatelessWidget {
  const _FieldRow({
    required this.field,
    required this.readOnly,
    required this.loads,
  });

  final DraftField field;
  final bool readOnly;
  final int loads;

  @override
  Widget build(BuildContext context) {
    final placement = switch (field.body) {
      EntryText(:final value) => ValuePlacement.of(value),
      EntryImage() => ValuePlacement.underItsKey,
    };
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Flex(
              direction: placement.direction,
              crossAxisAlignment: placement.alignment,
              spacing: 8,
              children: [
                Flexible(
                  flex: placement.share,
                  fit: FlexFit.tight,
                  child: _KeyField(
                    field: field,
                    readOnly: readOnly,
                    loads: loads,
                  ),
                ),
                Flexible(
                  flex: placement.share,
                  fit: FlexFit.tight,
                  child: switch (field.body) {
                    EntryText() => ValueField(field: field, readOnly: readOnly),
                    EntryImage(:final image) => ImageField(
                      field: field.id,
                      image: image,
                      readOnly: readOnly,
                    ),
                  },
                ),
              ],
            ),
          ),
          if (!readOnly) _DeleteField(field: field.id),
        ],
      ),
    );
  }
}

class _KeyField extends StatelessWidget {
  const _KeyField({
    required this.field,
    required this.readOnly,
    required this.loads,
  });

  final DraftField field;
  final bool readOnly;
  final int loads;

  @override
  Widget build(BuildContext context) {
    final scope = Caffeine.of(context);
    return TextFormField(
      key: ValueKey(("key", loads, field.id)),
      initialValue: field.key,
      readOnly: readOnly,
      onChanged: (typed) => draftKeyed(scope, (field: field.id, typed: typed)),
      decoration: const InputDecoration(
        labelText: "Key",
        border: OutlineInputBorder(),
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
    icon: const Icon(Icons.remove_circle_outline),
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
