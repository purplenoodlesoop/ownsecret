import "package:auto_route/auto_route.dart";
import "package:caffeine/caffeine.dart";
import "package:flutter/material.dart";
import "package:flutter_caffeine/flutter_caffeine.dart";
import "package:ownsecret/app/widget/card_page.dart";
import "package:ownsecret/app/widget/dock.dart";
import "package:ownsecret/app/widget/notice.dart";
import "package:ownsecret/app/widget/pieces.dart";
import "package:ownsecret/app/widget/reason.dart";
import "package:ownsecret/contacts/model/contacts_held.dart";
import "package:ownsecret/contacts/store/contacts.dart";
import "package:ownsecret/contacts/store/digits.dart";
import "package:ownsecret/entries/store/open.dart";
import "package:ownsecret/link/store/linking.dart";
import "package:ownsecret/link/widget/link_row.dart";
import "package:ownsecret/link/widget/make_link.dart";
import "package:ownsecret/session/model/reach.dart";
import "package:ownsecret/session/store/session.dart";
import "package:ownsecret/session/widget/unsaid.dart";
import "package:ownsecret/share/model/share.dart";
import "package:ownsecret/share/store/shares.dart";
import "package:ownsecret/share/widget/invite_field.dart";
import "package:ownsecret/share/widget/key_changed_notice.dart";
import "package:ownsecret/share/widget/recipient_row.dart";
import "package:ownsecret/update/widget/keeps_from_updates.dart";

@RoutePage()
class SharesScreen extends StatelessWidget {
  const SharesScreen({super.key, @PathParam("entryId") required this.entryId});

  final String entryId;

  @override
  Widget build(BuildContext context) => Caffeine(
    scopeFactory: (ctx) => Caffeine.of(ctx).fork(
      overrides: <StoreOverride>{
        recipients,
        invite,
        linking,
        contacts,
        recipientDigits,
        openEntryId.overrideWith(Store<String>.accum((_) => entryId)),
      },
    ),
    child: const KeepsFromUpdates(child: _Shares()),
  );
}

class _Shares extends StatelessWidget {
  const _Shares();

  @override
  Widget build(BuildContext context) => CardPage(
    title: "Shared with",
    dock: [
      RoundButton.close(onPressed: () => Navigator.of(context).maybePop()),
      const MakeLink(),
    ],
    children: const [
      _Answer(),
      LinkingAnswer(),
      InviteField(),
      Remark("The address that account is registered under."),
      _Held(),
    ],
  );
}

class _Answer extends StatelessWidget {
  const _Answer();

  @override
  Widget build(BuildContext context) {
    final scope = Caffeine.of(context);
    return Column(
      children: [
        if (context.state(accountChanges) case ChangesBlocked(:final reason))
          Notice(message: reason),
        if (context.state(contacts) case ContactsUnread(:final reason))
          Unsaid(reason),
        if (context.state(invite) case InviteFailed(:final reason))
          Notice(
            message: reason,
            tone: NoticeTone.wrong,
            onForgotten: () => inviteForgotten(scope),
          ),
        if (context.state(invite) case InviteKeyChanged(
          :final entryId,
          :final email,
        ))
          KeyChangedNotice(entryId: entryId, email: email),
      ],
    );
  }
}

class _Held extends StatelessWidget {
  const _Held();

  @override
  Widget build(BuildContext context) => switch (context.state(recipients)) {
    RecipientsAsking() => const Working.reaching(),
    RecipientsUnknown(:final reason) => Unsaid(reason, child: Remark(reason)),
    RecipientsKnown(:final held, :final links) =>
      held.isEmpty && links.isEmpty
          ? const Remark("This entry is not shared with anyone.")
          : Column(
              children: [
                for (final one in held)
                  RecipientRow(email: one.email, accepted: one.accepted),
                for (final link in links) LinkRow(link: link),
              ],
            ),
  };
}
