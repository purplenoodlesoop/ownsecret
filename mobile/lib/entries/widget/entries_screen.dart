import "dart:async";
import "dart:math";

import "package:auto_route/auto_route.dart";
import "package:caffeine/caffeine.dart";
import "package:flutter/material.dart";
import "package:flutter_caffeine/flutter_caffeine.dart";
import "package:ownsecret/app/router.dart";
import "package:ownsecret/app/widget/notice.dart";
import "package:ownsecret/contacts/store/exchange.dart";
import "package:ownsecret/entries/model/entry.dart";
import "package:ownsecret/entries/store/search.dart";
import "package:ownsecret/entries/widget/entry_rows.dart";
import "package:ownsecret/entries/widget/notices.dart";
import "package:ownsecret/fill/widget/filling_entrance.dart";
import "package:ownsecret/renewal/model/standing.dart";
import "package:ownsecret/renewal/store/renewing.dart";
import "package:ownsecret/session/model/reach.dart";
import "package:ownsecret/session/store/session.dart";
import "package:ownsecret/transfer/model/transfer.dart";
import "package:ownsecret/transfer/store/transfer.dart";
import "package:ownsecret/transfer/widget/transfer_menu.dart";
import "package:ownsecret/unlock/store/unlock.dart";

class EntriesScreen extends StatelessWidget {
  const EntriesScreen({super.key});

  @override
  Widget build(BuildContext context) => const Scaffold(
    appBar: _Bar(),
    body: SafeArea(
      child: Column(
        children: [
          _Search(),
          _Notices(),
          Expanded(child: EntryRows()),
        ],
      ),
    ),
    floatingActionButton: _AddEntry(),
  );
}

class _Bar extends StatelessWidget implements PreferredSizeWidget {
  const _Bar();

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) => AppBar(
    title: const Text("Entries"),
    actions: const [
      _Devices(),
      _Server(),
      _PhraseCheck(),
      FillingButton(),
      TransferMenu(),
      _Lock(),
    ],
  );
}

class _Devices extends StatelessWidget {
  const _Devices();

  @override
  Widget build(BuildContext context) => IconButton(
    onPressed: () => unawaited(context.router.push(const DevicesRoute())),
    icon: const Icon(Icons.devices),
    tooltip: "Devices",
  );
}

class _Server extends StatelessWidget {
  const _Server();

  @override
  Widget build(BuildContext context) => IconButton(
    onPressed: () => unawaited(context.router.push(const ServerRoute())),
    icon: const Icon(Icons.dns_outlined),
    tooltip: "Server address",
  );
}

class _PhraseCheck extends StatelessWidget {
  const _PhraseCheck();

  @override
  Widget build(BuildContext context) => IconButton(
    onPressed: () => unawaited(context.router.push(const PhraseCheckRoute())),
    icon: const Icon(Icons.key),
    tooltip: "Check the recovery phrase",
  );
}

class _Lock extends StatelessWidget {
  const _Lock();

  @override
  Widget build(BuildContext context) => IconButton(
    onPressed: () => lockAsked(Caffeine.of(context)),
    icon: const Icon(Icons.lock_outline),
    tooltip: "Lock",
  );
}

class _Search extends StatelessWidget {
  const _Search();

  @override
  Widget build(BuildContext context) {
    final scope = Caffeine.of(context);
    final asked = context.state(search);
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
      child: TextField(
        controller: context.state(searchField, listen: false),
        onChanged: (typed) => searchTyped(scope, typed),
        decoration: InputDecoration(
          prefixIcon: const Icon(Icons.search),
          labelText: "Search names and keys",
          border: const OutlineInputBorder(),
          suffixIcon: asked.isEmpty ? null : const _Empty(),
        ),
      ),
    );
  }
}

class _Empty extends StatelessWidget {
  const _Empty();

  @override
  Widget build(BuildContext context) {
    final scope = Caffeine.of(context);
    return IconButton(
      onPressed: () {
        scope.read(searchField).clear();
        searchTyped(scope, "");
      },
      icon: const Icon(Icons.close),
      tooltip: "Clear search",
    );
  }
}

class _Notices extends StatelessWidget {
  const _Notices();

  @override
  Widget build(BuildContext context) {
    final scope = Caffeine.of(context);
    return Column(
      children: [
        const ChangeNotices(),
        const WaitingNotice(),
        if (context.state(renewing) == Standing.behind)
          const Notice(message: Standing.behindReason),
        if (context.state(exchange).failure case final String reason)
          Notice(
            message: reason,
            tone: NoticeTone.wrong,
            onForgotten: () => exchangeForgotten(scope),
          ),
        switch (context.state(transfer)) {
          TransferDone(:final outcome) => Notice(
            message: outcome,
            onForgotten: () => transferForgotten(scope),
          ),
          TransferFailed(:final reason) => Notice(
            message: reason,
            tone: NoticeTone.wrong,
            onForgotten: () => transferForgotten(scope),
          ),
          TransferIdle() ||
          TransferWorking() ||
          TransferNeeding() => const SizedBox.shrink(),
        },
      ],
    );
  }
}

class _AddEntry extends StatelessWidget {
  const _AddEntry();

  @override
  Widget build(BuildContext context) {
    final allowed = context.state(accountChanges) is ChangesAllowed;
    final colours = Theme.of(context).colorScheme;
    return FloatingActionButton.extended(
      backgroundColor: allowed
          ? null
          : colours.onSurface.withValues(alpha: 0.12),
      foregroundColor: allowed
          ? null
          : colours.onSurface.withValues(alpha: 0.38),
      onPressed: allowed
          ? () => unawaited(
              context.router.push(
                EntryRoute(entryId: VaultEntry.mintId(Random.secure())),
              ),
            )
          : null,
      icon: const Icon(Icons.add),
      label: const Text("Add entry"),
    );
  }
}
