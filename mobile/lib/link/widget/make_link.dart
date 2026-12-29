import "dart:async";

import "package:caffeine/caffeine.dart";
import "package:flutter/material.dart";
import "package:flutter_caffeine/flutter_caffeine.dart";
import "package:ownsecret/app/theme.dart";
import "package:ownsecret/app/widget/dock.dart";
import "package:ownsecret/app/widget/notice.dart";
import "package:ownsecret/app/widget/pieces.dart";
import "package:ownsecret/app/widget/touch_card.dart";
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
    return PillButton(
      onPressed: allowed && !working
          ? () => linkAsked(scope, scope.read(openEntryId))
          : null,
      label: "Make a link",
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
    return Spaced(
      child: TouchCard(
        padding: const EdgeInsets.fromLTRB(16, 15, 12, 15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            NamedRow(
              leading: const IconTile(Icons.link_rounded),
              name: const Text("Link made"),
              under: Text(
                "It opens at ${address.page.host}. Whoever holds it can open "
                "this entry until it is revoked.",
              ),
              trailing: [
                SoftButton(
                  onPressed: () => linkingForgotten(scope),
                  icon: Icons.close_rounded,
                  tooltip: "Dismiss",
                ),
              ],
            ),
            SizedBox(height: Space.edge.size),
            Row(
              children: [
                PillButton(
                  onPressed: () => unawaited(address.copiedFrom(context)),
                  label: "Copy link",
                  weight: Weight.leading,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
