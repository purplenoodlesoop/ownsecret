import "dart:async";

import "package:auto_route/auto_route.dart";
import "package:flutter/material.dart";
import "package:flutter_caffeine/flutter_caffeine.dart";
import "package:ownsecret/app/router.dart";
import "package:ownsecret/entries/model/entry.dart";
import "package:ownsecret/fill/store/filling.dart";

class FillingButton extends StatelessWidget {
  const FillingButton({super.key});

  @override
  Widget build(BuildContext context) => context.state(filler).offered
      ? IconButton(
          onPressed: () => unawaited(context.router.push(const FillingRoute())),
          icon: const Icon(Icons.password),
          tooltip: "Filling in",
        )
      : const SizedBox.shrink();
}

class WaitingNotice extends StatelessWidget {
  const WaitingNotice({super.key});

  @override
  Widget build(BuildContext context) {
    final waiting = context.state(filling).waiting;
    return waiting == 0
        ? const SizedBox.shrink()
        : ListTile(
            tileColor: Theme.of(context).colorScheme.surfaceContainerHigh,
            title: Text(
              "${waiting.counted("password", "passwords")} saved from "
              "sign-in forms, not added yet",
            ),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => unawaited(context.router.push(const FillingRoute())),
          );
  }
}
