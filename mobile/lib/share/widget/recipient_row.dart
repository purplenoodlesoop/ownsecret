import "dart:async";

import "package:caffeine/caffeine.dart";
import "package:flutter/material.dart";
import "package:flutter_caffeine/flutter_caffeine.dart";
import "package:ownsecret/app/widget/confirm.dart";
import "package:ownsecret/app/widget/pieces.dart";
import "package:ownsecret/app/widget/touch_card.dart";
import "package:ownsecret/contacts/store/digits.dart";
import "package:ownsecret/contacts/widget/share_digits.dart";
import "package:ownsecret/entries/store/open.dart";
import "package:ownsecret/session/model/reach.dart";
import "package:ownsecret/session/store/session.dart";
import "package:ownsecret/share/store/shares.dart";

class RecipientRow extends StatelessWidget {
  const RecipientRow({required this.email, required this.accepted, super.key});

  final String email;
  final bool accepted;

  @override
  Widget build(BuildContext context) {
    final allowed = context.state(accountChanges) is ChangesAllowed;
    final digits = accepted
        ? null
        : context.state(recipientDigits)[email.toLowerCase()];
    return Spaced(
      child: TouchCard(
        padding: const EdgeInsets.fromLTRB(16, 15, 12, 15),
        child: NamedRow(
          leading: IconTile(
            accepted
                ? Icons.person_outline_rounded
                : Icons.mail_outline_rounded,
          ),
          name: Text(email),
          under: accepted ? null : _Waiting(digits: digits),
          trailing: [
            SoftButton(
              onPressed: allowed ? () => unawaited(_takingBack(context)) : null,
              icon: accepted
                  ? Icons.person_remove_outlined
                  : Icons.undo_rounded,
              tooltip: accepted ? "Revoke" : "Withdraw",
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _takingBack(BuildContext context) async {
    final scope = Caffeine.of(context);
    final agreed = await Confirm.ask(
      context,
      title: accepted ? "Revoke this share?" : "Withdraw this invitation?",
      question: accepted
          ? "$email loses access to the entry. This does not take back "
                "anything they have already read."
          : "The invitation leaves $email's list. No field of the entry ever "
                "reached them.",
      act: accepted ? "Revoke" : "Withdraw",
    );
    if (agreed) {
      revokeAsked(scope, (entryId: scope.read(openEntryId), email: email));
    }
  }
}

class _Waiting extends StatelessWidget {
  const _Waiting({required this.digits});

  final String? digits;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      const Text("Invitation waiting"),
      if (digits case final String shown) ShareDigits(digits: shown),
    ],
  );
}
