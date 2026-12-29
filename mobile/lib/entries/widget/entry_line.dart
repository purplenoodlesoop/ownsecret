import "package:flutter/material.dart";
import "package:ownsecret/app/theme.dart";
import "package:ownsecret/app/widget/pieces.dart";
import "package:ownsecret/cipher/model/entry_content.dart";
import "package:ownsecret/entries/model/entry.dart";
import "package:ownsecret/fill/model/login_fields.dart";
import "package:ownsecret/transfer/model/keepass_naming.dart";

extension EntryLine on VaultEntry {
  String get line {
    final counted = fieldCount.counted("field", "fields");
    return shared
        ? "$counted · Shared with you"
        : content.sites.firstOrNull?.host ?? _openName ?? counted;
  }

  String? get _openName => content.fields
      .whereType<EntryText>()
      .where((field) => field.shown && field.names && field.value.isNotEmpty)
      .firstOrNull
      ?.value;
}

class Initial extends StatelessWidget {
  const Initial({
    required this.title,
    required this.colour,
    required this.ink,
    this.isBig = false,
    super.key,
  });

  Initial.of(VaultEntry entry, {required Flavour flavour, super.key})
    : title = entry.title,
      colour = flavour.ground,
      ink = flavour.ink,
      isBig = false;

  final String title;

  final Color colour;

  final Color ink;

  final bool isBig;

  @override
  Widget build(BuildContext context) => ExcludeSemantics(
    child: Tile(
      colour: colour,
      size: isBig ? Space.bigTile : Space.tile,
      rounding: isBig ? Rounding.bigTile : Rounding.tile,
      child: Text(
        title.trim().characters.first.toUpperCase(),
        textScaler: TextScaler.noScaling,
        style: TextStyle(
          color: ink,
          fontSize: isBig ? 25 : 20,
          fontWeight: FontWeight.w600,
        ),
      ),
    ),
  );
}
