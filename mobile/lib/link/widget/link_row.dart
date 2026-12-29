import "dart:async";

import "package:caffeine/caffeine.dart";
import "package:flutter/material.dart";
import "package:flutter_caffeine/flutter_caffeine.dart";
import "package:ownsecret/app/widget/confirm.dart";
import "package:ownsecret/app/widget/pieces.dart";
import "package:ownsecret/app/widget/touch_card.dart";
import "package:ownsecret/entries/store/open.dart";
import "package:ownsecret/gen/ownsecret/v1/common.pb.dart" as pb;
import "package:ownsecret/link/store/linking.dart";
import "package:ownsecret/link/widget/link_copy.dart";
import "package:ownsecret/session/model/reach.dart";
import "package:ownsecret/session/store/session.dart";

class LinkRow extends StatelessWidget {
  const LinkRow({required this.link, super.key});

  final pb.Link link;

  @override
  Widget build(BuildContext context) {
    final allowed = context.state(accountChanges) is ChangesAllowed;
    return Spaced(
      child: TouchCard(
        padding: const EdgeInsets.fromLTRB(16, 15, 12, 15),
        child: NamedRow(
          leading: const IconTile(Icons.link_rounded),
          name: _MadeAt(millis: link.madeAtMillis.toInt()),
          under: const Text("Opens this entry in a browser, with no account"),
          trailing: [
            SoftButton(
              onPressed: () => unawaited(_copying(context)),
              icon: Icons.copy_outlined,
              tooltip: "Copy link",
            ),
            SoftButton(
              onPressed: allowed ? () => unawaited(_revoking(context)) : null,
              icon: Icons.link_off,
              tooltip: "Revoke link",
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _copying(BuildContext context) async {
    final address = await Caffeine.of(context).addressOf(link);
    if (address != null && context.mounted) {
      await address.copiedFrom(context);
    }
  }

  Future<void> _revoking(BuildContext context) async {
    final scope = Caffeine.of(context);
    final agreed = await Confirm.ask(
      context,
      title: "Revoke this link?",
      question:
          "The link opens nothing from now on. This does not take back "
          "anything its holder has already read.",
      act: "Revoke",
    );
    if (agreed) {
      linkRevokeAsked(scope, (
        entryId: scope.read(openEntryId),
        linkId: link.linkId,
      ));
    }
  }
}

class _MadeAt extends StatelessWidget {
  const _MadeAt({required this.millis});

  final int millis;

  @override
  Widget build(BuildContext context) {
    final words = MaterialLocalizations.of(context);
    final made = DateTime.fromMillisecondsSinceEpoch(millis);
    return Text(
      "Link made ${words.formatMediumDate(made)}, "
      "${words.formatTimeOfDay(TimeOfDay.fromDateTime(made))}",
    );
  }
}
