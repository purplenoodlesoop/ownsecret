import "dart:async";

import "package:caffeine/caffeine.dart";
import "package:flutter/material.dart";
import "package:flutter_caffeine/flutter_caffeine.dart";
import "package:ownsecret/app/theme.dart";
import "package:ownsecret/app/widget/field.dart";
import "package:ownsecret/app/widget/pieces.dart";
import "package:ownsecret/entries/model/draft.dart";
import "package:ownsecret/entries/model/value_editors.dart";
import "package:ownsecret/entries/store/draft.dart";
import "package:ownsecret/entries/store/editors.dart";
import "package:ownsecret/entries/store/images.dart";
import "package:ownsecret/entries/store/reveal.dart";
import "package:ownsecret/entries/widget/clipboard.dart";
import "package:ownsecret/entries/widget/image_asking.dart";
import "package:ownsecret/generator/widget/generator_sheet.dart";
import "package:ownsecret/session/model/reach.dart";
import "package:ownsecret/session/store/session.dart";

class ValueField extends StatelessWidget {
  const ValueField({super.key, required this.field});

  final DraftField field;

  @override
  Widget build(BuildContext context) {
    final scope = Caffeine.of(context);
    final controller = context.state(valueEditors, listen: false).of(field);
    return Focus(
      onFocusChange: (has) => fieldFocused(scope, (field: field.id, has: has)),
      child: Row(
        spacing: Space.between.size,
        children: [
          Expanded(
            child: _ValueText(controller: controller, field: field),
          ),
          _ValueButton(field: field),
        ],
      ),
    );
  }
}

class _ValueText extends StatelessWidget {
  const _ValueText({required this.controller, required this.field});

  final MaskedValueController controller;

  final DraftField field;

  @override
  Widget build(BuildContext context) {
    final scope = Caffeine.of(context);
    final words = Theme.of(context).textTheme;
    return LayoutBuilder(
      builder: (context, constraints) => SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: ConstrainedBox(
          constraints: BoxConstraints(minWidth: constraints.maxWidth),
          child: IntrinsicWidth(
            child: Named(
              "Value of ${field.key}",
              child: TextField(
                controller: controller,
                maxLines: null,
                autocorrect: false,
                enableSuggestions: false,
                enableIMEPersonalizedLearning: false,
                smartDashesType: SmartDashesType.disabled,
                smartQuotesType: SmartQuotesType.disabled,
                keyboardType: TextInputType.multiline,
                textInputAction: TextInputAction.newline,
                scrollPadding: FieldLook.scrollPadding(context),
                style: field.isOpen
                    ? words.labelMedium
                    : Lettering.secret(words.labelMedium),
                decoration: InputDecoration(
                  isCollapsed: true,
                  border: InputBorder.none,
                  hintText: field.awaitsCode
                      ? "Secret, or otpauth://"
                      : "Value",
                  hintStyle: words.labelMedium?.copyWith(
                    color: Appearance.of(context).soft,
                  ),
                ),
                onChanged: (typed) =>
                    draftValued(scope, (field: field.id, typed: typed)),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _ValueButton extends StatelessWidget {
  const _ValueButton({required this.field});

  final DraftField field;

  @override
  Widget build(BuildContext context) {
    final scope = Caffeine.of(context);
    final allowed = context.state(accountChanges) is ChangesAllowed;
    return switch (field) {
      DraftField(made: true) => SoftButton(
        onPressed: () => draftMadeAnew(scope, field.id),
        icon: Icons.refresh_rounded,
        tooltip: "Another one",
      ),
      DraftField(awaitsCode: true) => SoftButton(
        onPressed: () => unawaited(_picturing(context)),
        icon: Icons.qr_code_rounded,
        tooltip: "Read a QR code",
      ),
      DraftField(value: "", isOpen: true) => const SizedBox.shrink(),
      DraftField(value: "") => SoftButton(
        onPressed: allowed ? () => unawaited(_generating(context)) : null,
        icon: Icons.casino_outlined,
        tooltip: "Generate",
      ),
      _ => SoftButton(
        onPressed: () => unawaited(_copying(context)),
        icon: Icons.copy_outlined,
        tooltip: "Copy",
      ),
    };
  }

  Future<void> _picturing(BuildContext context) async {
    final scope = Caffeine.of(context);
    final origin = await PictureOrigin.askedFrom(context);
    if (origin != null) {
      codePictured(scope, (origin: origin, field: field.id));
    }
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
