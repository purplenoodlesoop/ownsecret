import "dart:async";

import "package:caffeine/caffeine.dart";
import "package:flutter/material.dart";
import "package:flutter_caffeine/flutter_caffeine.dart";
import "package:ownsecret/app/theme.dart";
import "package:ownsecret/app/widget/pieces.dart";
import "package:ownsecret/app/widget/said.dart";
import "package:ownsecret/app/widget/touch_card.dart";
import "package:ownsecret/cipher/model/entry_content.dart";
import "package:ownsecret/codes/store/clock.dart";
import "package:ownsecret/codes/widget/running_code.dart";
import "package:ownsecret/entries/model/draft.dart";
import "package:ownsecret/entries/model/mask.dart";
import "package:ownsecret/entries/store/open.dart";
import "package:ownsecret/entries/store/reveal.dart";
import "package:ownsecret/entries/widget/clipboard.dart";
import "package:ownsecret/entries/widget/image_field.dart";

class ReadingField extends StatelessWidget {
  const ReadingField({required this.field, super.key});

  final DraftField field;

  @override
  Widget build(BuildContext context) => Spaced(
    child: switch (field.body) {
      EntryText() => _Text(field: field),
      EntryImage(:final image) => TouchCard(
        padding: _padding,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(field.label, style: Theme.of(context).textTheme.bodySmall),
            ImageField(field: field.id, image: image),
          ],
        ),
      ),
    },
  );

  static const _padding = EdgeInsets.fromLTRB(20, 15, 16, 15);
}

class _Text extends StatelessWidget {
  const _Text({required this.field});

  final DraftField field;

  @override
  Widget build(BuildContext context) {
    final scope = Caffeine.of(context);
    final words = Theme.of(context).textTheme;
    final isTheirs = context.state(openEntryShared);
    final isRevealed = context.state(revealedField) == field.id;
    final code = field.code;
    final isShown = !isTheirs && (field.isOpen || isRevealed);
    return Said(
      saying: "Copied",
      builder: (context, label, say) => TouchCard(
        padding: ReadingField._padding,
        does: "copy",
        onTap: field.value.isEmpty
            ? null
            : () => unawaited(_copying(say, code?.at(scope.read(clock)()))),
        child: ConstrainedBox(
          constraints: BoxConstraints(minHeight: Space.tile.size),
          child: Row(
            spacing: Space.row.size,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    label(field.label),
                    const SizedBox(height: 2),
                    if (code != null && !isRevealed)
                      RunningCode(code: code)
                    else
                      Text(
                        switch (field.value) {
                          "" => "Empty",
                          final String value when isShown => value,
                          final String value => value.masked,
                        },
                        softWrap: isShown,
                        overflow: isShown ? null : TextOverflow.fade,
                        semanticsLabel: isShown || field.value.isEmpty
                            ? null
                            : "hidden",
                        style: field.isOpen || field.value.isEmpty
                            ? words.labelMedium
                            : Lettering.secret(words.labelMedium),
                      ),
                  ],
                ),
              ),
              if (!field.isOpen && !isTheirs && field.value.isNotEmpty)
                SoftButton(
                  onPressed: () =>
                      fieldFocused(scope, (field: field.id, has: !isRevealed)),
                  icon: isRevealed
                      ? Icons.visibility_outlined
                      : Icons.visibility_off_outlined,
                  tooltip: isRevealed
                      ? "Hide"
                      : code == null
                      ? "Show"
                      : "Show the secret",
                ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _copying(VoidCallback say, String? code) async {
    await SensitiveClipboard.platform.copy(code ?? field.value);
    say();
  }
}

extension on DraftField {
  String get label => switch (key.trim()) {
    "" => "No name",
    final String said => said[0].toUpperCase() + said.substring(1),
  };
}
