import "dart:async";

import "package:caffeine/caffeine.dart";
import "package:flutter/material.dart";
import "package:flutter_caffeine/flutter_caffeine.dart";
import "package:ownsecret/app/widget/confirm.dart";
import "package:ownsecret/app/widget/notice.dart";
import "package:ownsecret/contacts/model/refusal.dart";
import "package:ownsecret/session/model/reach.dart";
import "package:ownsecret/session/store/session.dart";
import "package:ownsecret/share/store/shares.dart";

class KeyChangedNotice extends StatelessWidget {
  const KeyChangedNotice({
    required this.entryId,
    required this.email,
    super.key,
  });

  final String entryId;

  final String email;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.end,
    children: [
      Notice(
        message: const ShareRefusal.keyChanged().reason,
        tone: NoticeTone.wrong,
        onForgotten: () => inviteForgotten(Caffeine.of(context)),
      ),
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: TextButton(
          onPressed: context.state(accountChanges) is ChangesAllowed
              ? () => unawaited(_anew(context))
              : null,
          child: const Text("Remember them anew"),
        ),
      ),
    ],
  );

  Future<void> _anew(BuildContext context) async {
    final scope = Caffeine.of(context);
    final agreed = await Confirm.ask(
      context,
      title: "Remember $email anew?",
      question:
          "Their key is another one than before. That is so when they made "
          "their account again, and also when somebody stands in their place. "
          "Ask them first. Both of you are then shown six digits to compare.",
      act: "Invite anew",
    );
    if (agreed) {
      inviteAnewAsked(scope, (entryId: entryId, email: email));
    }
  }
}
