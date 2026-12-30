import "dart:async";

import "package:auto_route/auto_route.dart";
import "package:caffeine/caffeine.dart";
import "package:flutter/material.dart";
import "package:flutter_caffeine/flutter_caffeine.dart";
import "package:ownsecret/app/router.dart";
import "package:ownsecret/app/widget/card_page.dart";
import "package:ownsecret/app/widget/dock.dart";
import "package:ownsecret/app/widget/pieces.dart";
import "package:ownsecret/app/widget/reason.dart";
import "package:ownsecret/entries/store/open.dart";
import "package:ownsecret/undo/model/undo.dart";
import "package:ownsecret/undo/store/history.dart";
import "package:ownsecret/undo/widget/written_at.dart";

@RoutePage()
class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key, @PathParam("entryId") required this.entryId});

  final String entryId;

  @override
  Widget build(BuildContext context) => Caffeine(
    scopeFactory: (ctx) => Caffeine.of(ctx).fork(
      overrides: <StoreOverride>{
        history,
        historyAsked,
        openEntryId.overrideWith(Store<String>.accum((_) => entryId)),
      },
    ),
    child: const _Versions(),
  );
}

class _Versions extends StatelessWidget {
  const _Versions();

  @override
  Widget build(BuildContext context) => CardPage(
    title: "Earlier versions",
    dock: [
      RoundButton.close(onPressed: () => Navigator.of(context).maybePop()),
    ],
    children: switch (context.state(history)) {
      HistoryAsking() => const [Working.reaching()],
      HistoryUnknown(:final reason) => [
        Reason(reason),
        QuietButton(
          label: "Try again",
          onPressed: () => historyAsked(Caffeine.of(context)),
        ),
      ],
      HistoryKnown(:final versions) when versions.isEmpty => const [
        Remark("This entry has not been changed yet."),
      ],
      HistoryKnown(:final versions) => [
        for (final one in versions)
          WideCard(
            icon: Icons.history_rounded,
            name: one.writtenAtMillis.toInt().momentIn(context),
            onTap: () => unawaited(
              context.router.push(
                VersionRoute(
                  entryId: one.entryId,
                  version: one.version.toInt(),
                ),
              ),
            ),
          ),
        const Remark(
          "What the entry held from that moment on. The last ten are kept, "
          "and nobody it is shared with sees them.",
        ),
      ],
    },
  );
}
