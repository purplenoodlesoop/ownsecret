import "package:caffeine/caffeine.dart";
import "package:fast_immutable_collections/fast_immutable_collections.dart";
import "package:flutter/material.dart";
import "package:flutter_caffeine/flutter_caffeine.dart";
import "package:ownsecret/app/widget/dock.dart";
import "package:ownsecret/app/widget/field.dart";
import "package:ownsecret/app/widget/pieces.dart";
import "package:ownsecret/entries/model/entry.dart";
import "package:ownsecret/entries/model/write.dart";
import "package:ownsecret/entries/store/writes.dart";
import "package:ownsecret/fill/model/login_fields.dart";
import "package:ownsecret/fill/store/placeless.dart";
import "package:ownsecret/session/model/reach.dart";
import "package:ownsecret/session/store/session.dart";

class PlacelessRows extends StatelessWidget {
  const PlacelessRows({super.key});

  @override
  Widget build(BuildContext context) {
    final placeless = context.state(placelessEntries);
    final proposed = context.state(websitesProposed);
    return placeless.isEmpty
        ? const SizedBox.shrink()
        : Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SectionName("Entries with no website"),
              Remark(
                proposed.isEmpty
                    ? "They hold a password and are offered on no site until "
                          "they say which one is theirs."
                    : "They hold a password and are offered on no site until "
                          "they say which one is theirs. Where the name gives "
                          "it away, a website is filled in for you to look "
                          "over, change or refuse.",
              ),
              const _SavingAll(),
              for (final entry in placeless)
                _PlacelessRow(
                  key: ValueKey((entry.entryId, proposed[entry.entryId])),
                  entry: entry,
                  proposed: proposed[entry.entryId],
                ),
            ],
          );
  }
}

class _SavingAll extends StatelessWidget {
  const _SavingAll();

  @override
  Widget build(BuildContext context) {
    final scope = Caffeine.of(context);
    final allowed = context.state(accountChanges) is ChangesAllowed;
    final now = context.state(write);
    final shown = context.state(websitesShown);
    final ready = context
        .state(placelessEntries)
        .where((entry) => shown.containsKey(entry.entryId));
    final goingOn = ready.any((entry) => now.left.contains(entry.entryId));
    final many = ready.length.counted("website", "websites");
    return ready.length < 2 && !goingOn
        ? const SizedBox.shrink()
        : Spaced(
            child: Row(
              children: [
                PillButton(
                  onPressed: allowed && now is! WriteWorking
                      ? () => entriesSaved(
                          scope,
                          ready
                              .map((entry) => entry.at(shown[entry.entryId]!))
                              .toIList(),
                        )
                      : null,
                  label: goingOn ? "Go on: save $many" : "Save all $many",
                  weight: Weight.leading,
                ),
              ],
            ),
          );
  }
}

class _PlacelessRow extends StatelessWidget {
  const _PlacelessRow({required this.entry, this.proposed, super.key});

  final VaultEntry entry;

  final String? proposed;

  @override
  Widget build(BuildContext context) {
    final scope = Caffeine.of(context);
    final allowed = context.state(accountChanges) is ChangesAllowed;
    final shown = context.state(websitesShown)[entry.entryId];
    return TypedField(
      label: entry.title,
      initial: proposed ?? "",
      hint: "Type its website",
      keyboard: TextInputType.url,
      onTyped: (address) =>
          websiteTyped(scope, (entryId: entry.entryId, address: address)),
      trailing: [
        if (proposed != null)
          SoftButton(
            onPressed: () => websiteRefused(scope, entry.entryId),
            icon: Icons.close_rounded,
            tooltip: "Not this website",
          ),
        SoftButton(
          onPressed: allowed && shown != null
              ? () => entrySaved(scope, entry.at(shown))
              : null,
          icon: Icons.check_rounded,
          tooltip: "Save website",
        ),
      ],
    );
  }
}

extension on VaultEntry {
  EntrySave at(String address) =>
      (entryId: entryId, content: content.placedAt(address));
}
