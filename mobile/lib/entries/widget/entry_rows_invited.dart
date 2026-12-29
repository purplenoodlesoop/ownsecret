part of "entry_rows.dart";

class _Invited extends StatelessWidget {
  const _Invited({required this.invitation});

  final VaultInvitation invitation;

  @override
  Widget build(BuildContext context) {
    final allowed = context.state(accountChanges) is ChangesAllowed;
    final scope = Caffeine.of(context);
    return ListTile(
      leading: const Icon(Icons.mark_email_unread_outlined),
      title: Text(invitation.title),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Shared by ${invitation.fromEmail}"),
          if (context.state(invitationDigits)[invitation.entryId]
              case final String digits)
            ShareDigits(digits: digits),
        ],
      ),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            tooltip: "Decline",
            icon: const Icon(Icons.close),
            onPressed: allowed ? () => unawaited(_declining(context)) : null,
          ),
          IconButton(
            tooltip: "Accept",
            icon: const Icon(Icons.check),
            onPressed: allowed
                ? () => invitationAccepted(scope, invitation.entryId)
                : null,
          ),
        ],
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
