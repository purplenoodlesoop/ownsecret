import "dart:async";

import "package:auto_route/auto_route.dart";
import "package:caffeine/caffeine.dart";
import "package:flutter/material.dart";
import "package:flutter_caffeine/flutter_caffeine.dart";
import "package:ownsecret/app/router.dart";
import "package:ownsecret/app/theme.dart";
import "package:ownsecret/app/widget/confirm.dart";
import "package:ownsecret/app/widget/pieces.dart";
import "package:ownsecret/app/widget/reason.dart";
import "package:ownsecret/app/widget/touch_card.dart";
import "package:ownsecret/contacts/store/digits.dart";
import "package:ownsecret/contacts/widget/share_digits.dart";
import "package:ownsecret/entries/model/entry.dart";
import "package:ownsecret/entries/store/entries.dart";
import "package:ownsecret/entries/store/search.dart";
import "package:ownsecret/entries/store/writes.dart";
import "package:ownsecret/entries/widget/entry_line.dart";
import "package:ownsecret/entries/widget/letting_go.dart";
import "package:ownsecret/gen/ownsecret/v1/common.pb.dart" as pb;
import "package:ownsecret/session/model/reach.dart";
import "package:ownsecret/session/store/session.dart";
import "package:ownsecret/session/widget/unsaid.dart";

part "entry_rows_invited.dart";
part "entry_rows_unopened.dart";

class EntryRows extends StatelessWidget {
  const EntryRows({super.key});

  @override
  Widget build(BuildContext context) => switch (context.state(entries)) {
    EntriesReading() => const SliverToBoxAdapter(child: Working()),
    EntriesUnread(:final reason) => SliverToBoxAdapter(child: Unsaid(reason)),
    EntriesRead() => const _Rows(),
  };
}

class _Rows extends StatelessWidget {
  const _Rows();

  @override
  Widget build(BuildContext context) {
    final rows = context.state(listed);
    final invited = rows.whereType<InvitedRow>().toList();
    final held = rows.where((row) => row is! InvitedRow).toList();
    return SliverMainAxisGroup(
      slivers: [
        SliverList.builder(
          itemCount: invited.length,
          itemBuilder: (_, at) => _Invited(invitation: invited[at].invitation),
        ),
        if (rows.isEmpty)
          const SliverToBoxAdapter(child: _Nothing())
        else
          SliverList.builder(
            itemCount: held.length,
            itemBuilder: (_, at) => switch (held[at]) {
              ListedRow(:final entry) => _Row(entry: entry),
              UnopenedRow(:final sealed) => _Unopened(sealed: sealed),
              InvitedRow() => const SizedBox.shrink(),
            },
          ),
      ],
    );
  }
}

class _Nothing extends StatelessWidget {
  const _Nothing();

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 60, horizontal: 20),
    child: Text(
      context.state(search).isEmpty
          ? "Nothing here yet."
          : "Nothing is called that.",
      textAlign: TextAlign.center,
      style: Theme.of(context).textTheme.bodyMedium
          ?.copyWith(color: Appearance.of(context).soft),
    ),
  );
}

class _Row extends StatelessWidget {
  const _Row({required this.entry});

  final VaultEntry entry;

  @override
  Widget build(BuildContext context) {
    final card = TouchCard(
      onTap: () => unawaited(
        context.router.push(
          EntryRoute(entryId: entry.entryId, shared: entry.shared),
        ),
      ),
      padding: const EdgeInsets.fromLTRB(16, 15, 16, 15),
      child: NamedRow(
        leading: Initial.of(
          entry,
          flavour: Appearance.of(context).flavour(entry.entryId),
        ),
        name: Text(entry.title, maxLines: 1, overflow: TextOverflow.ellipsis),
        under: Text(entry.line, maxLines: 1, overflow: TextOverflow.ellipsis),
      ),
    );
    return Spaced(
      child: context.state(accountChanges) is ChangesAllowed && _swipes(context)
          ? Dismissible(
              key: ValueKey((entry.entryId, entry.shared)),
              direction: DismissDirection.endToStart,
              background: const _Sweep(),
              confirmDismiss: (_) => entry.asksToLetGo(context),
              onDismissed: (_) => entry.letGo(Caffeine.of(context)),
              child: card,
            )
          : card,
    );
  }

  static bool _swipes(BuildContext context) =>
      switch (Theme.of(context).platform) {
        TargetPlatform.android || TargetPlatform.iOS => true,
        TargetPlatform.linux ||
        TargetPlatform.macOS ||
        TargetPlatform.windows ||
        TargetPlatform.fuchsia => false,
      };
}

class _Sweep extends StatelessWidget {
  const _Sweep();

  @override
  Widget build(BuildContext context) {
    final look = Appearance.of(context);
    return Container(
      alignment: Alignment.centerRight,
      decoration: BoxDecoration(
        color: look.wrong,
        borderRadius: Rounding.card.all,
      ),
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Icon(Icons.delete_outline_rounded, color: look.onWrong),
    );
  }
}
