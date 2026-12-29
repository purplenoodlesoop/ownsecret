import "package:flutter/material.dart";
import "package:flutter_caffeine/flutter_caffeine.dart";
import "package:ownsecret/app/theme.dart";
import "package:ownsecret/app/widget/pieces.dart";
import "package:ownsecret/cipher/model/entry_content.dart";
import "package:ownsecret/entries/model/entry.dart";
import "package:ownsecret/entries/store/draft.dart";
import "package:ownsecret/entries/store/open.dart";
import "package:ownsecret/entries/widget/entry_line.dart";
import "package:ownsecret/entries/widget/reading_field.dart";
import "package:ownsecret/fill/model/filler.dart";
import "package:ownsecret/fill/model/login_fields.dart";
import "package:ownsecret/fill/store/filling.dart";

class EntryCards extends StatelessWidget {
  const EntryCards({this.isInAccount = true, super.key});

  final bool isInAccount;

  @override
  Widget build(BuildContext context) {
    final shown = context.state(draft);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _Head(content: shown.saved, isInAccount: isInAccount),
        for (final field in shown.fields)
          ReadingField(key: ValueKey(field.id), field: field),
        const Remark("Touch a card to copy it."),
      ],
    );
  }
}

class _Head extends StatelessWidget {
  const _Head({required this.content, required this.isInAccount});

  final EntryContent content;

  final bool isInAccount;

  @override
  Widget build(BuildContext context) {
    final entryId = context.state(openEntryId);
    final flavour = Appearance.of(context)
        .flavour(entryId.isEmpty ? content.name : entryId);
    final words = Theme.of(context).textTheme;
    final title = VaultEntry.titleOf(content.name);
    return Spaced(
      child: Container(
        constraints: BoxConstraints(minHeight: Space.head.size),
        decoration: BoxDecoration(
          color: flavour.ground,
          borderRadius: Rounding.head.all,
        ),
        padding: const EdgeInsets.fromLTRB(24, 24, 24, 22),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Initial(
              title: title,
              colour: flavour.tile,
              ink: flavour.ink,
              isBig: true,
            ),
            const SizedBox(height: 34),
            Semantics(
              header: true,
              namesRoute: true,
              child: Text(
                title,
                style: words.headlineMedium?.copyWith(color: flavour.ink),
              ),
            ),
            const SizedBox(height: 3),
            Text(
              _fillsInOn(context) ?? "You copy it yourself",
              style: words.bodyMedium?.copyWith(color: flavour.soft),
            ),
          ],
        ),
      ),
    );
  }

  String? _fillsInOn(BuildContext context) {
    final site = content.password == null ? null : content.sites.firstOrNull;
    return site != null &&
            isInAccount &&
            context.state(filling).state == FillerState.on
        ? "Fills itself in on ${site.host}"
        : null;
  }
}
