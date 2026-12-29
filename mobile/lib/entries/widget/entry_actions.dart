import "dart:async";

import "package:auto_route/auto_route.dart";
import "package:caffeine/caffeine.dart";
import "package:flutter/material.dart";
import "package:flutter_caffeine/flutter_caffeine.dart";
import "package:ownsecret/app/router.dart";
import "package:ownsecret/app/widget/confirm.dart";
import "package:ownsecret/entries/store/draft.dart";
import "package:ownsecret/entries/store/open.dart";
import "package:ownsecret/entries/store/writes.dart";
import "package:ownsecret/session/model/reach.dart";
import "package:ownsecret/session/store/session.dart";

class SaveEntry extends StatelessWidget {
  const SaveEntry({super.key});

  @override
  Widget build(BuildContext context) {
    final scope = Caffeine.of(context);
    final allowed = context.state(accountChanges) is ChangesAllowed;
    final waiting = context.state(draft).unsaved;
    return IconButton(
      onPressed: allowed && waiting
          ? () => entrySaved(scope, (
              entryId: scope.read(openEntryId),
              content: scope.read(draft).content,
            ))
          : null,
      icon: const Icon(Icons.save_outlined),
      tooltip: "Save",
    );
  }
}

class ShareEntry extends StatelessWidget {
  const ShareEntry({super.key});

  @override
  Widget build(BuildContext context) => IconButton(
    onPressed: () => unawaited(
      context.router.push(
        SharesRoute(entryId: Caffeine.of(context).read(openEntryId)),
      ),
    ),
    icon: const Icon(Icons.group_add_outlined),
    tooltip: "Shared with",
  );
}

class DeleteEntry extends StatelessWidget {
  const DeleteEntry({super.key});

  @override
  Widget build(BuildContext context) {
    final allowed = context.state(accountChanges) is ChangesAllowed;
    return IconButton(
      onPressed: allowed ? () => unawaited(_deleting(context)) : null,
      icon: const Icon(Icons.delete_outline),
      tooltip: "Delete",
    );
  }

  Future<void> _deleting(BuildContext context) async {
    final scope = Caffeine.of(context);
    final navigator = Navigator.of(context);
    final agreed = await Confirm.ask(
      context,
      title: "Delete this entry?",
      question:
          "It goes from this account and from everyone it is shared "
          "with.",
      act: "Delete",
    );
    if (agreed) {
      entryDeleted(scope, scope.read(openEntryId));
      navigator.pop();
    }
  }
}

class DropEntry extends StatelessWidget {
  const DropEntry({super.key});

  @override
  Widget build(BuildContext context) {
    final allowed = context.state(accountChanges) is ChangesAllowed;
    return IconButton(
      onPressed: allowed ? () => unawaited(_dropping(context)) : null,
      icon: const Icon(Icons.person_remove_outlined),
      tooltip: "Drop",
    );
  }

  Future<void> _dropping(BuildContext context) async {
    final scope = Caffeine.of(context);
    final navigator = Navigator.of(context);
    final agreed = await Confirm.ask(
      context,
      title: "Drop this entry?",
      question: "You give up your own access to it. Its owner keeps it.",
      act: "Drop",
    );
    if (agreed) {
      shareDropped(scope, scope.read(openEntryId));
      navigator.pop();
    }
  }
}
