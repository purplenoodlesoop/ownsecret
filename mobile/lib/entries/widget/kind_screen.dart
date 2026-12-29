import "dart:async";
import "dart:math";

import "package:auto_route/auto_route.dart";
import "package:flutter/material.dart";
import "package:ownsecret/app/router.dart";
import "package:ownsecret/app/widget/card_page.dart";
import "package:ownsecret/app/widget/dock.dart";
import "package:ownsecret/app/widget/pieces.dart";
import "package:ownsecret/entries/model/entry.dart";
import "package:ownsecret/entries/model/kind.dart";

@RoutePage()
class KindScreen extends StatelessWidget {
  const KindScreen({super.key});

  @override
  Widget build(BuildContext context) => CardPage(
    title: "What is it?",
    dock: [
      RoundButton.close(onPressed: () => Navigator.of(context).maybePop()),
    ],
    children: [
      for (final kind in EntryKind.values)
        WideCard(
          icon: kind.icon,
          name: kind.title,
          under: kind.said,
          onTap: () => unawaited(
            context.router.replace(
              EntryRoute(
                entryId: VaultEntry.mintId(Random.secure()),
                kind: kind.name,
              ),
            ),
          ),
        ),
    ],
  );
}

extension on EntryKind {
  IconData get icon => switch (this) {
    EntryKind.login => Icons.key_rounded,
    EntryKind.card => Icons.credit_card_rounded,
    EntryKind.note => Icons.sticky_note_2_outlined,
    EntryKind.other => Icons.more_horiz_rounded,
  };
}
