import "dart:async";

import "package:caffeine/caffeine.dart";
import "package:flutter/material.dart";
import "package:flutter_caffeine/flutter_caffeine.dart";
import "package:ownsecret/app/widget/notice.dart";
import "package:ownsecret/entries/store/open.dart";
import "package:ownsecret/link/model/link_address.dart";
import "package:ownsecret/link/model/linking.dart";
import "package:ownsecret/link/store/linking.dart";
import "package:ownsecret/link/widget/link_copy.dart";
import "package:ownsecret/session/model/reach.dart";
import "package:ownsecret/session/store/session.dart";

class MakeLink extends StatelessWidget {
  const MakeLink({super.key});

  @override
  Widget build(BuildContext context) {
    final scope = Caffeine.of(context);
    final allowed = context.state(accountChanges) is ChangesAllowed;
    final working = context.state(linking) is LinkingWorking;
    return Padding(
      padding: const EdgeInsets.only(right: 16),
      child: FilledButton.tonalIcon(
        onPressed: allowed && !working
            ? () => linkAsked(scope, scope.read(openEntryId))
            : null,
        icon: const Icon(Icons.add_link),
        label: const Text("Make a link"),
      ),
    );
  }
}

class LinkingAnswer extends StatelessWidget {
  const LinkingAnswer({super.key});

  @override
  Widget build(BuildContext context) {
    final scope = Caffeine.of(context);
    return switch (context.state(linking)) {
      LinkingMade(:final address) => _Made(address: address),
      LinkingFailed(:final reason) => Notice(
        message: reason,
        tone: NoticeTone.wrong,
        onForgotten: () => linkingForgotten(scope),
      ),
      LinkingIdle() || LinkingWorking() => const SizedBox.shrink(),
    };
  }
}

class _Made extends StatelessWidget {
  const _Made({required this.address});

  final LinkAddress address;

  @override
  Widget build(BuildContext context) {
    final scope = Caffeine.of(context);
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: ListTile(
        leading: const Icon(Icons.link),
        title: const Text("Link made"),
        subtitle: Text(
          "It opens at ${address.page.host}. Whoever holds it can open this "
          "entry until it is revoked.",
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            FilledButton(
              onPressed: () => unawaited(address.copiedFrom(context)),
              child: const Text("Copy link"),
            ),
            IconButton(
              onPressed: () => linkingForgotten(scope),
              icon: const Icon(Icons.close),
              tooltip: "Dismiss",
            ),
          ],
        ),
      ),
    );
  }
}
