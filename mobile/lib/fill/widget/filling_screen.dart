import "package:auto_route/auto_route.dart";
import "package:caffeine/caffeine.dart";
import "package:flutter/material.dart";
import "package:flutter_caffeine/flutter_caffeine.dart";
import "package:ownsecret/app/widget/reason.dart";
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
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text("Filling in")),
    body: ListView(
      padding: const EdgeInsets.all(16),
      children: const [
        ChangeNotices(),
        _Standing(),
        ArrivalRows(),
        _Picks(),
        PlacelessRows(),
      ],
    ),
  );
}

class _Standing extends StatelessWidget {
  const _Standing();

  @override
  Widget build(BuildContext context) {
    final scope = Caffeine.of(context);
    final now = context.state(filling);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 12,
      children: [
        Text(switch (now.state) {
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
        if (now.state != FillerState.unavailable)
          FilledButton.tonal(
            onPressed: () => fillingAsked(scope),
            child: Text(
              now.state == FillerState.off
                  ? "Turn on"
                  : "Open the system's settings",
            ),
          ),
        if (now.trouble case final String said) Reason(said),
      ],
    );
  }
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
              const FillingHeading("Apps you picked an entry for"),
              for (final pick in picks) _PickRow(pick: pick),
            ],
          );
  }
}

class _PickRow extends StatelessWidget {
  const _PickRow({required this.pick});

  final Pick pick;

  @override
  Widget build(BuildContext context) => ListTile(
    contentPadding: EdgeInsets.zero,
    title: Text(pick.name),
    subtitle: Text(
      context
              .state(entries)
              .held
              .where((entry) => entry.entryId == pick.entryId)
              .firstOrNull
              ?.title ??
          "An entry that is gone",
    ),
    trailing: IconButton(
      onPressed: () => pickForgotten(Caffeine.of(context), pick),
      icon: const Icon(Icons.close),
      tooltip: "Forget",
    ),
  );
}

class FillingHeading extends StatelessWidget {
  const FillingHeading(this.said, {super.key});

  final String said;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(top: 24, bottom: 8),
    child: Text(said, style: Theme.of(context).textTheme.titleMedium),
  );
}
