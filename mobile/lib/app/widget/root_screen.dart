import "package:auto_route/auto_route.dart";
import "package:flutter/material.dart";
import "package:flutter_caffeine/flutter_caffeine.dart";
import "package:ownsecret/app/widget/reason.dart";
import "package:ownsecret/entries/widget/entries_screen.dart";
import "package:ownsecret/fill/store/filling.dart";
import "package:ownsecret/renewal/store/renewing.dart";
import "package:ownsecret/server/store/settling.dart";
import "package:ownsecret/session/model/session.dart";
import "package:ownsecret/session/store/session.dart";
import "package:ownsecret/signin/widget/entrance_screen.dart";
import "package:ownsecret/sync/store/watch.dart";
import "package:ownsecret/undo/store/kept_days.dart";

@RoutePage()
class RootScreen extends StatelessWidget {
  const RootScreen({super.key});

  @override
  Widget build(BuildContext context) => switch (context.state(session)) {
    SessionUnread() => const Scaffold(body: Working()),
    SessionSignedOut() => const EntranceScreen(),
    SessionSignedIn() => const _Account(),
  };
}

class _Account extends StatelessWidget {
  const _Account();

  @override
  Widget build(BuildContext context) {
    context
      ..state(watching)
      ..state(filling)
      ..state(keptDays)
      ..state(renewing)
      ..state(settled);
    return const EntriesScreen();
  }
}
