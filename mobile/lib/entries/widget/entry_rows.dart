import "dart:async";

import "package:auto_route/auto_route.dart";
import "package:caffeine/caffeine.dart";
import "package:flutter/material.dart";
import "package:flutter_caffeine/flutter_caffeine.dart";
import "package:ownsecret/app/router.dart";
import "package:ownsecret/app/widget/confirm.dart";
import "package:ownsecret/contacts/store/digits.dart";
import "package:ownsecret/contacts/widget/share_digits.dart";
import "package:ownsecret/entries/model/entry.dart";
import "package:ownsecret/entries/store/entries.dart";
import "package:ownsecret/entries/store/search.dart";
import "package:ownsecret/entries/store/writes.dart";
import "package:ownsecret/gen/ownsecret/v1/common.pb.dart" as pb;
import "package:ownsecret/session/model/reach.dart";
import "package:ownsecret/session/store/session.dart";

part "entry_rows_invited.dart";
part "entry_rows_unopened.dart";

class EntryRows extends StatelessWidget {
  const EntryRows({super.key});

  @override
  Widget build(BuildContext context) => switch (context.state(entries)) {
    EntriesReading() => const Center(child: CircularProgressIndicator()),
    EntriesUnread(:final reason) => Center(
      child: Padding(padding: const EdgeInsets.all(24), child: Text(reason)),
    ),
    EntriesRead() => const _Rows(),
  };
}

class _Rows extends StatelessWidget {
  const _Rows();

  @override
  Widget build(BuildContext context) {
    final rows = context.state(listed);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const _Held(),
        Expanded(
          child: rows.isEmpty
              ? const Center(child: Text("Nothing here yet."))
              : ListView.builder(
                  itemCount: rows.length,
                  itemBuilder: (_, at) => switch (rows[at]) {
                    InvitedRow(:final invitation) => _Invited(
                      invitation: invitation,
                    ),
                    ListedRow(:final entry) => _Row(entry: entry),
                    UnopenedRow(:final sealed) => _Unopened(sealed: sealed),
                  },
                ),
        ),
      ],
    );
  }
}

class _Held extends StatelessWidget {
  const _Held();

  @override
  Widget build(BuildContext context) {
    final held = context.state(entriesHeldCount);
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Text(
          held.counted("entry", "entries"),
          style: Theme.of(context).textTheme.labelLarge,
        ),
      ),
    );
  }
}

class _Row extends StatelessWidget {
  const _Row({required this.entry});

  final VaultEntry entry;

  @override
  Widget build(BuildContext context) {
    final allowed = context.state(accountChanges) is ChangesAllowed;
    final fields = entry.fieldCount.counted("field", "fields");
    final tile = ListTile(
      title: Text(entry.title),
      subtitle: Text(entry.shared ? "$fields · Shared with you" : fields),
      leading: Icon(entry.shared ? Icons.group_outlined : Icons.key_outlined),
      trailing: allowed && !_swipes(context)
          ? IconButton(
              onPressed: () => unawaited(_letGo(context)),
              icon: Icon(
                entry.shared
                    ? Icons.person_remove_outlined
                    : Icons.delete_outline,
              ),
              tooltip: entry.shared ? "Drop" : "Delete",
            )
          : null,
      onTap: () => unawaited(
        context.router.push(
          EntryRoute(entryId: entry.entryId, shared: entry.shared),
        ),
      ),
    );
    final card = Card(
      margin: const EdgeInsets.fromLTRB(16, 4, 16, 4),
      clipBehavior: Clip.antiAlias,
      child: tile,
    );
    return allowed && _swipes(context)
        ? Dismissible(
            key: ValueKey((entry.entryId, entry.shared)),
            direction: DismissDirection.endToStart,
            background: const _Sweep(),
            confirmDismiss: (_) => _asking(context),
            onDismissed: (_) => _go(Caffeine.of(context)),
            child: card,
          )
        : card;
  }

  static bool _swipes(BuildContext context) =>
      switch (Theme.of(context).platform) {
        TargetPlatform.android || TargetPlatform.iOS => true,
        TargetPlatform.linux ||
        TargetPlatform.macOS ||
        TargetPlatform.windows ||
        TargetPlatform.fuchsia => false,
      };

  Future<void> _letGo(BuildContext context) async {
    final scope = Caffeine.of(context);
    if (await _asking(context)) {
      _go(scope);
    }
  }

  Future<bool> _asking(BuildContext context) => Confirm.ask(
    context,
    title: entry.shared ? "Drop this entry?" : "Delete this entry?",
    question: entry.shared
        ? "You give up your own access to ${entry.title}. Its owner keeps it."
        : "${entry.title} goes from this account and from everyone it is "
              "shared with.",
    act: entry.shared ? "Drop" : "Delete",
  );

  void _go(EventSource scope) => entry.shared
      ? shareDropped(scope, entry.entryId)
      : entryDeleted(scope, entry.entryId);
}

class _Sweep extends StatelessWidget {
  const _Sweep();

  @override
  Widget build(BuildContext context) => Container(
    alignment: Alignment.centerRight,
    color: Theme.of(context).colorScheme.errorContainer,
    padding: const EdgeInsets.symmetric(horizontal: 24),
    child: Icon(
      Icons.delete_outline,
      color: Theme.of(context).colorScheme.onErrorContainer,
    ),
  );
}
