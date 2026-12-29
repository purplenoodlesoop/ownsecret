import "dart:async";

import "package:auto_route/auto_route.dart";
import "package:caffeine/caffeine.dart";
import "package:flutter/material.dart";
import "package:flutter_caffeine/flutter_caffeine.dart";
import "package:ownsecret/app/router.dart";
import "package:ownsecret/app/widget/card_page.dart";
import "package:ownsecret/app/widget/dock.dart";
import "package:ownsecret/app/widget/reason.dart";
import "package:ownsecret/entries/model/entry.dart";
import "package:ownsecret/entries/store/changing.dart";
import "package:ownsecret/entries/store/entries.dart";
import "package:ownsecret/entries/store/open.dart";
import "package:ownsecret/entries/widget/entry_cards.dart";
import "package:ownsecret/entries/widget/letting_go.dart";
import "package:ownsecret/entries/widget/notices.dart";
import "package:ownsecret/session/model/reach.dart";
import "package:ownsecret/session/store/session.dart";
import "package:ownsecret/undo/store/kept_days.dart";

class ReadingPage extends StatelessWidget {
  const ReadingPage({super.key});

  @override
  Widget build(BuildContext context) {
    final shared = context.state(openEntryShared);
    final isRead = context.state(entries) is! EntriesReading;
    return CardPage.slivers(
      dock: [
        RoundButton.close(onPressed: () => Navigator.of(context).maybePop()),
        if (shared) const _Drop() else ...const [_Change(), _Share()],
      ],
      slivers: [
        const SliverToBoxAdapter(child: ChangeNotices()),
        SliverToBoxAdapter(
          child: isRead ? const EntryCards() : const Working(),
        ),
        if (!shared && context.state(keptDays) > 0)
          const SliverToBoxAdapter(child: _Earlier()),
      ],
    );
  }
}

class _Earlier extends StatelessWidget {
  const _Earlier();

  @override
  Widget build(BuildContext context) => QuietButton(
    label: "Earlier versions",
    onPressed: () => unawaited(
      context.router.push(
        HistoryRoute(entryId: Caffeine.of(context).read(openEntryId)),
      ),
    ),
  );
}

class _Change extends StatelessWidget {
  const _Change();

  @override
  Widget build(BuildContext context) => PillButton(
    label: "Change",
    onPressed: () => changeAsked(Caffeine.of(context), true),
  );
}

class _Share extends StatelessWidget {
  const _Share();

  @override
  Widget build(BuildContext context) => RoundButton(
    onPressed: () => unawaited(
      context.router.push(
        SharesRoute(entryId: Caffeine.of(context).read(openEntryId)),
      ),
    ),
    icon: Icons.person_add_alt_1_outlined,
    tooltip: "Shared with",
  );
}

class _Drop extends StatelessWidget {
  const _Drop();

  @override
  Widget build(BuildContext context) {
    final entry = context
        .state(entries)
        .entry(context.state(openEntryId), shared: true);
    return PillButton(
      label: "Drop",
      onPressed:
          entry != null && context.state(accountChanges) is ChangesAllowed
          ? () => unawaited(entry.leaves(context))
          : null,
    );
  }
}
