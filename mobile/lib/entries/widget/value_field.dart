import "dart:async";

import "package:caffeine/caffeine.dart";
import "package:flutter/material.dart";
import "package:flutter_caffeine/flutter_caffeine.dart";
import "package:ownsecret/entries/model/draft.dart";
import "package:ownsecret/entries/model/value_editors.dart";
import "package:ownsecret/entries/store/draft.dart";
import "package:ownsecret/entries/store/editors.dart";
import "package:ownsecret/entries/store/reveal.dart";
import "package:ownsecret/entries/widget/clipboard.dart";
import "package:ownsecret/generator/widget/generator_sheet.dart";
import "package:ownsecret/session/model/reach.dart";
import "package:ownsecret/session/store/session.dart";

class ValueField extends StatelessWidget {
  const ValueField({super.key, required this.field, required this.readOnly});

  final DraftField field;

  final bool readOnly;

  @override
  Widget build(BuildContext context) {
    final scope = Caffeine.of(context);
    final editing = context.state(revealedField) == field.id;
    final controller = context.state(valueEditors, listen: false).of(field);
    return Focus(
      onFocusChange: (has) => fieldFocused(scope, (field: field.id, has: has)),
      child: InputDecorator(
        isFocused: editing,
        isEmpty: field.value.isEmpty,
        decoration: InputDecoration(
          labelText: "Value",
          border: const OutlineInputBorder(),
          suffixIcon: _ValueButton(field: field, readOnly: readOnly),
        ),
        child: _ValueText(
          controller: controller,
          readOnly: readOnly,
          field: field.id,
        ),
      ),
    );
  }
}

class _ValueText extends StatelessWidget {
  const _ValueText({
    required this.controller,
    required this.readOnly,
    required this.field,
  });

  final MaskedValueController controller;
  final bool readOnly;
  final int field;

  @override
  Widget build(BuildContext context) {
    final scope = Caffeine.of(context);
    return LayoutBuilder(
      builder: (context, constraints) => SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: ConstrainedBox(
          constraints: BoxConstraints(minWidth: constraints.maxWidth),
          child: IntrinsicWidth(
            child: TextField(
              controller: controller,
              readOnly: readOnly,
              maxLines: null,
              autocorrect: false,
              enableSuggestions: false,
              enableIMEPersonalizedLearning: false,
              smartDashesType: SmartDashesType.disabled,
              smartQuotesType: SmartQuotesType.disabled,
              keyboardType: TextInputType.multiline,
              textInputAction: TextInputAction.newline,
              decoration: null,
              onChanged: (typed) =>
                  draftValued(scope, (field: field, typed: typed)),
            ),
          ),
        ),
      ),
    );
  }
}

class _ValueButton extends StatelessWidget {
  const _ValueButton({required this.field, required this.readOnly});

  final DraftField field;
  final bool readOnly;

  @override
  Widget build(BuildContext context) {
    final allowed = context.state(accountChanges) is ChangesAllowed;
    return field.value.isEmpty && !readOnly
        ? IconButton(
            onPressed: allowed ? () => unawaited(_generating(context)) : null,
            icon: const Icon(Icons.casino_outlined),
            tooltip: "Generate",
          )
        : IconButton(
            onPressed: () => unawaited(_copying(context)),
            icon: const Icon(Icons.copy_outlined),
            tooltip: "Copy",
          );
  }

  Future<void> _generating(BuildContext context) async {
    final scope = Caffeine.of(context);
    final taken = await GeneratorSheet.ask(context);
    if (taken != null) {
      draftGenerated(scope, (field: field.id, value: taken));
    }
  }

  Future<void> _copying(BuildContext context) async {
    final messenger = ScaffoldMessenger.of(context);
    await SensitiveClipboard.platform.copy(field.value);
    messenger.showSnackBar(
      const SnackBar(content: Text("Copied to the clipboard.")),
    );
  }
}
