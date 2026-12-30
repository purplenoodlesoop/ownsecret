import "package:auto_route/auto_route.dart";
import "package:caffeine/caffeine.dart";
import "package:flutter/material.dart";
import "package:flutter_caffeine/flutter_caffeine.dart";
import "package:ownsecret/app/theme.dart";
import "package:ownsecret/app/widget/card_page.dart";
import "package:ownsecret/app/widget/dock.dart";
import "package:ownsecret/app/widget/pieces.dart";
import "package:ownsecret/app/widget/reason.dart";
import "package:ownsecret/app/widget/touch_card.dart";
import "package:ownsecret/entries/store/entries.dart";
import "package:ownsecret/entries/widget/notices.dart";
import "package:ownsecret/fill/model/arrival.dart";
import "package:ownsecret/fill/model/filler.dart";
import "package:ownsecret/fill/store/filling.dart";
import "package:ownsecret/fill/widget/arrival_rows.dart";
import "package:ownsecret/fill/widget/placeless_rows.dart";

@RoutePage()
class FillingScreen extends StatelessWidget {
  const FillingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final now = context.state(filling);
    return CardPage(
      title: "Filling in",
      dock: [
        RoundButton.close(onPressed: () => Navigator.of(context).maybePop()),
        if (now.state != FillerState.unavailable)
          PillButton(
            onPressed: () => fillingAsked(Caffeine.of(context)),
            label: now.state == FillerState.off
                ? "Turn on"
                : "Open the system's settings",
            weight: now.state == FillerState.off
                ? Weight.leading
                : Weight.quiet,
          ),
      ],
      children: [
        const ChangeNotices(),
        _Standing(state: now.state),
        if (now.trouble case final String said) Reason(said),
        const ArrivalRows(),
        const _Picks(),
        const PlacelessRows(),
      ],
    );
  }
}

class _Standing extends StatelessWidget {
  const _Standing({required this.state});

  final FillerState state;

  @override
  Widget build(BuildContext context) => Spaced(
    child: TouchCard(
      padding: EdgeInsets.all(Space.inside.size),
      child: Text(switch (state) {
        FillerState.unavailable =>
          "This device cannot fill in passwords from OwnSecret: it needs a "
              "screen lock and a recent system, and on a Mac an app signed "
              "for an Apple account.",
        FillerState.off =>
          "Turned on, the system offers your entries where a site or an "
              "app asks to sign in, each only where its address says it "
              "belongs, and fills one in after Face ID, a fingerprint or "
              "your passcode.",
        FillerState.empty || FillerState.on =>
          "On. An entry is offered on the site its website field names, "
              "after Face ID, a fingerprint or your passcode.",
      }),
    ),
  );
}

class _Picks extends StatelessWidget {
  const _Picks();

  @override
  Widget build(BuildContext context) {
    final picks = context.state(filling).picks;
    return picks.isEmpty
        ? const SizedBox.shrink()
        : Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SectionName("Apps and sites you picked an entry for"),
              for (final pick in picks) _PickRow(pick: pick),
            ],
          );
  }
}

class _PickRow extends StatelessWidget {
  const _PickRow({required this.pick});

  final Pick pick;

  @override
  Widget build(BuildContext context) => WideCard(
    icon: pick.site == null ? Icons.apps_rounded : Icons.language_rounded,
    name: pick.name,
    under:
        context
            .state(entries)
            .held
            .where((entry) => entry.entryId == pick.entryId)
            .firstOrNull
            ?.title ??
        "An entry that is gone",
    trailing: [
      SoftButton(
        onPressed: () => pickForgotten(Caffeine.of(context), pick),
        icon: Icons.close_rounded,
        tooltip: "Forget",
      ),
    ],
  );
}
