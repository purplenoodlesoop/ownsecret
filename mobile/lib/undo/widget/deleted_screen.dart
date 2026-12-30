import "dart:async";

import "package:auto_route/auto_route.dart";
import "package:caffeine/caffeine.dart";
import "package:flutter/material.dart";
import "package:flutter_caffeine/flutter_caffeine.dart";
import "package:ownsecret/app/router.dart";
import "package:ownsecret/app/theme.dart";
import "package:ownsecret/app/widget/card_page.dart";
import "package:ownsecret/app/widget/dock.dart";
import "package:ownsecret/app/widget/pieces.dart";
import "package:ownsecret/app/widget/reason.dart";
import "package:ownsecret/app/widget/touch_card.dart";
import "package:ownsecret/entries/model/entry.dart";
import "package:ownsecret/entries/widget/entry_line.dart";
import "package:ownsecret/entries/widget/notices.dart";
import "package:ownsecret/session/widget/unsaid.dart";
import "package:ownsecret/undo/model/undo.dart";
import "package:ownsecret/undo/store/deleted.dart";
import "package:ownsecret/undo/store/kept_days.dart";

@RoutePage()
class DeletedScreen extends StatelessWidget {
  const DeletedScreen({super.key});

  @override
  Widget build(BuildContext context) => Caffeine(
    scopeFactory: (ctx) =>
        Caffeine.of(ctx)
            .fork(overrides: <StoreOverride>{deleted, deletedAsked}),
    child: const _Entries(),
  );
}

class _Entries extends StatelessWidget {
  const _Entries();

  @override
  Widget build(BuildContext context) => CardPage(
    title: "Deleted entries",
    dock: [
      RoundButton.close(onPressed: () => Navigator.of(context).maybePop()),
    ],
    children: [
      if (context.state(deleted) is! DeletedAsking) const ChangeNotices(),
      ...switch (context.state(deleted)) {
        DeletedAsking() => const [Working.reaching()],
        DeletedUnknown(:final reason) => [
          Unsaid(reason),
          QuietButton(
            label: "Try again",
            onPressed: () => deletedAsked(Caffeine.of(context)),
          ),
        ],
        DeletedKnown(:final rows) when rows.isEmpty => const [
          Remark("Nothing has been deleted lately."),
        ],
        DeletedKnown(:final rows) => [
          for (final row in rows) _Row(row: row),
          Remark(
            "They go for good ${context.state(keptDays)} days after they were "
            "deleted. One that comes back is shared with nobody.",
          ),
        ],
      },
    ],
  );
}

class _Row extends StatelessWidget {
  const _Row({required this.row});

  final DeletedRow row;

  @override
  Widget build(BuildContext context) {
    final entryId = row.deleted.entryId;
    final flavour = Appearance.of(context).flavour(entryId);
    final title = switch (row.content) {
      null => "An entry that does not open",
      final content => VaultEntry.titleOf(content.name),
    };
    return Spaced(
      child: TouchCard(
        onTap: row.content == null
            ? null
            : () => unawaited(
                context.router.push(
                  VersionRoute(
                    entryId: entryId,
                    version: row.deleted.version.toInt(),
                    deleted: true,
                  ),
                ),
              ),
        padding: const EdgeInsets.fromLTRB(16, 15, 16, 15),
        child: NamedRow(
          leading: Initial(
            title: title,
            colour: flavour.ground,
            ink: flavour.ink,
          ),
          name: Text(title, maxLines: 1, overflow: TextOverflow.ellipsis),
          under: Text("${row.daysLeft.counted("day", "days")} left"),
        ),
      ),
    );
  }
}
