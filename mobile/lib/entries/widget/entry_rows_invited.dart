part of "entry_rows.dart";

class _Invited extends StatelessWidget {
  const _Invited({required this.invitation});

  final VaultInvitation invitation;

  @override
  Widget build(BuildContext context) {
    final allowed = context.state(accountChanges) is ChangesAllowed;
    final scope = Caffeine.of(context);
    return Spaced(
      child: TouchCard(
        padding: const EdgeInsets.fromLTRB(16, 15, 12, 15),
        child: NamedRow(
          leading: const IconTile(Icons.mail_outline_rounded),
          name: Text(invitation.title),
          under: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Shared by ${invitation.fromEmail}"),
              if (context.state(invitationDigits)[invitation.entryId]
                  case final String digits)
                ShareDigits(digits: digits),
            ],
          ),
          trailing: [
            SoftButton(
              tooltip: "Decline",
              icon: Icons.close_rounded,
              onPressed: allowed ? () => unawaited(_declining(context)) : null,
            ),
            SoftButton(
              tooltip: "Accept",
              icon: Icons.check_rounded,
              onPressed: allowed
                  ? () => invitationAccepted(scope, invitation.entryId)
                  : null,
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _declining(BuildContext context) async {
    final scope = Caffeine.of(context);
    final agreed = await Confirm.ask(
      context,
      title: "Decline this invitation?",
      question:
          "Nothing of ${invitation.title} stays with you, and "
          "${invitation.fromEmail} is not told how it ended.",
      act: "Decline",
    );
    if (agreed) {
      shareDropped(scope, invitation.entryId);
    }
  }
}
