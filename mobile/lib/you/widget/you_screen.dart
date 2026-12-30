import "dart:async";

import "package:auto_route/auto_route.dart";
import "package:caffeine/caffeine.dart";
import "package:flutter/material.dart";
import "package:flutter_caffeine/flutter_caffeine.dart";
import "package:ownsecret/app/router.dart";
import "package:ownsecret/app/widget/card_page.dart";
import "package:ownsecret/app/widget/dock.dart";
import "package:ownsecret/app/widget/pieces.dart";
import "package:ownsecret/entries/model/entry.dart";
import "package:ownsecret/entries/widget/notices.dart";
import "package:ownsecret/fill/model/filler.dart";
import "package:ownsecret/fill/store/filling.dart";
import "package:ownsecret/fill/store/placeless.dart";
import "package:ownsecret/session/model/session.dart";
import "package:ownsecret/session/store/session.dart";
import "package:ownsecret/transfer/widget/transfer_card.dart";
import "package:ownsecret/transfer/widget/transfer_notice.dart";
import "package:ownsecret/undo/store/kept_days.dart";
import "package:ownsecret/unlock/store/unlock.dart";

@RoutePage()
class YouScreen extends StatelessWidget {
  const YouScreen({super.key});

  @override
  Widget build(BuildContext context) => CardPage(
    title: "You",
    dock: [
      RoundButton.close(onPressed: () => Navigator.of(context).maybePop()),
      PillButton(
        label: "Lock now",
        onPressed: () {
          final scope = Caffeine.of(context);
          Navigator.of(context).popUntil((route) => route.isFirst);
          lockAsked(scope);
        },
      ),
    ],
    children: const [
      ChangeNotices(),
      TransferNotice(),
      _Filling(),
      _Devices(),
      _Words(),
      TransferCard(),
      _Deleted(),
      _Server(),
    ],
  );
}

class _Filling extends StatelessWidget {
  const _Filling();

  @override
  Widget build(BuildContext context) => context.state(filler).offered
      ? const _FillingCard()
      : const _WebsitesCard();
}

class _FillingCard extends StatelessWidget {
  const _FillingCard();

  @override
  Widget build(BuildContext context) => WideCard(
    icon: Icons.password_rounded,
    name: "Fill in passwords",
    under: switch (context.state(filling).state) {
      FillerState.on || FillerState.empty => "On, for apps and websites",
      FillerState.off => "Off",
      FillerState.unavailable => "Not on this device",
    },
    onTap: () => unawaited(context.router.push(const FillingRoute())),
  );
}

class _WebsitesCard extends StatelessWidget {
  const _WebsitesCard();

  @override
  Widget build(BuildContext context) {
    final placeless = context.state(placelessEntries).length;
    return placeless == 0
        ? const SizedBox.shrink()
        : WideCard(
            icon: Icons.password_rounded,
            name: "Websites of your passwords",
            under:
                "${placeless.counted("entry names", "entries name")} none, so "
                "no device can fill them in",
            onTap: () => unawaited(context.router.push(const FillingRoute())),
          );
  }
}

class _Devices extends StatelessWidget {
  const _Devices();

  @override
  Widget build(BuildContext context) => WideCard(
    icon: Icons.smartphone_rounded,
    name: "Your devices",
    under: "See them, cut one off, or leave",
    onTap: () => unawaited(context.router.push(const DevicesRoute())),
  );
}

class _Words extends StatelessWidget {
  const _Words();

  @override
  Widget build(BuildContext context) => WideCard(
    icon: Icons.notes_rounded,
    name: "Twelve words",
    under: "Check the ones you wrote down",
    onTap: () => unawaited(context.router.push(const PhraseCheckRoute())),
  );
}

class _Deleted extends StatelessWidget {
  const _Deleted();

  @override
  Widget build(BuildContext context) => switch (context.state(keptDays)) {
    0 => const SizedBox.shrink(),
    final int days => WideCard(
      icon: Icons.history_rounded,
      name: "Deleted entries",
      under: "They can come back for $days days",
      onTap: () => unawaited(context.router.push(const DeletedRoute())),
    ),
  };
}

class _Server extends StatelessWidget {
  const _Server();

  @override
  Widget build(BuildContext context) => WideCard(
    icon: Icons.home_outlined,
    name: "Your server",
    under: switch (context.state(session)) {
      SessionSignedIn(:final account) =>
        Uri.tryParse(account.server.text)?.host ?? account.server.text,
      SessionUnread() || SessionSignedOut() => null,
    },
    onTap: () => unawaited(context.router.push(const ServerRoute())),
  );
}
