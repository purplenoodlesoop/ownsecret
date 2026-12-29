import "dart:async";

import "package:caffeine/caffeine.dart";
import "package:flutter/material.dart";
import "package:flutter_caffeine/flutter_caffeine.dart";
import "package:ownsecret/app/widget/confirm.dart";
import "package:ownsecret/app/widget/reason.dart";
import "package:ownsecret/devices/model/leaving.dart";
import "package:ownsecret/devices/store/leaving.dart";
import "package:ownsecret/session/model/reach.dart";
import "package:ownsecret/session/store/session.dart";

class LeavingControls extends StatelessWidget {
  const LeavingControls({super.key});

  static Future<void> _delete(BuildContext context) async {
    final scope = Caffeine.of(context);
    final went = await Confirm.ask(
      context,
      title: "Delete this account?",
      question:
          "Its entries go from every one of its devices, and from the lists "
          "of everyone they were shared with. The address is free again.",
      act: "Delete",
    );
    if (went) {
      accountDeleted(scope);
    }
  }

  static Future<void> _remove(BuildContext context) async {
    final scope = Caffeine.of(context);
    final went = await Confirm.ask(
      context,
      title: "Remove the account from this device?",
      question:
          "The server is not told. Getting back in takes an approval on "
          "another device or the recovery phrase.",
      act: "Remove",
    );
    if (went) {
      sessionWiped(scope);
    }
  }

  @override
  Widget build(BuildContext context) {
    final changes = context.state(accountChanges);
    final going = context.state(leaving) is LeavingGoing;
    final allowed = changes is ChangesAllowed && !going;
    final scope = Caffeine.of(context);
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (changes case ChangesBlocked(:final reason)) Reason(reason),
          if (context.state(leaving) case LeavingFailed(:final reason))
            Reason(reason),
          FilledButton.tonal(
            onPressed: allowed ? () => signedOut(scope) : null,
            child: const Text("Sign out"),
          ),
          const SizedBox(height: 8),
          TextButton(
            onPressed: allowed ? () => unawaited(_delete(context)) : null,
            child: const Text("Delete this account"),
          ),
          if (context.state(reach) is ReachUnrecognised)
            TextButton(
              onPressed: () => unawaited(_remove(context)),
              child: const Text("Remove the account from this device"),
            ),
        ],
      ),
    );
  }
}
