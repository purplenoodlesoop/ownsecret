import "dart:math";

import "package:caffeine/caffeine.dart";
import "package:flutter/material.dart";
import "package:flutter_caffeine/flutter_caffeine.dart";
import "package:ownsecret/app/widget/reason.dart";
import "package:ownsecret/entries/model/entry.dart";
import "package:ownsecret/entries/store/entries.dart";
import "package:ownsecret/entries/store/writes.dart";
import "package:ownsecret/fill/model/arrival.dart";
import "package:ownsecret/fill/model/filling.dart";
import "package:ownsecret/fill/model/login_fields.dart";
import "package:ownsecret/fill/model/public_suffixes.dart";
import "package:ownsecret/fill/store/arrivals.dart";
import "package:ownsecret/fill/store/filling.dart";
import "package:ownsecret/fill/widget/filling_screen.dart";
import "package:ownsecret/session/model/reach.dart";
import "package:ownsecret/session/store/session.dart";

class ArrivalRows extends StatelessWidget {
  const ArrivalRows({super.key});

  @override
  Widget build(BuildContext context) {
    final scope = Caffeine.of(context);
    final waiting = context.state(filling).waiting;
    final suffixes = context.state(publicSuffixes);
    final held = context.state(arrivals);
    return waiting == 0
        ? const SizedBox.shrink()
        : Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const FillingHeading("Saved from sign-in forms"),
              if (held case ArrivalsOpened(:final held) when suffixes != null)
                for (final arrival in held)
                  _ArrivalRow(arrival: arrival, suffixes: suffixes)
              else
                FilledButton(
                  onPressed: () => arrivalsAsked(scope),
                  child: Text(
                    "Show ${waiting.counted("password", "passwords")}",
                  ),
                ),
              if (held case ArrivalsRefused(:final reason)) Reason(reason),
            ],
          );
  }
}

class _ArrivalRow extends StatelessWidget {
  const _ArrivalRow({required this.arrival, required this.suffixes});

  final Arrival arrival;

  final PublicSuffixes suffixes;

  @override
  Widget build(BuildContext context) {
    final scope = Caffeine.of(context);
    final allowed = context.state(accountChanges) is ChangesAllowed;
    final changed = arrival.changes(context.state(entries).owned, suffixes);
    return ListTile(
      contentPadding: EdgeInsets.zero,
      title: Text(arrival.place),
      subtitle: Text(
        [
          if (arrival.username.isNotEmpty) arrival.username,
          if (changed == null)
            "Makes a new entry"
          else if (arrival.isHeldBy(changed))
            "Already the password of ${changed.title}"
          else
            "Changes the password of ${changed.title}",
        ].join("\n"),
      ),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextButton(
            onPressed: () => arrivalDiscarded(scope, arrival.id),
            child: const Text("Discard"),
          ),
          if (!arrival.isHeldBy(changed))
            FilledButton(
              onPressed: allowed ? () => _adding(scope, changed) : null,
              child: Text(changed == null ? "Add" : "Change"),
            ),
        ],
      ),
    );
  }

  void _adding(Scope scope, VaultEntry? changed) {
    final entryId = changed?.entryId ?? VaultEntry.mintId(Random.secure());
    arrivalAdded(scope, (arrivalId: arrival.id, entryId: entryId));
    entrySaved(scope, (
      entryId: entryId,
      content: changed?.content.withPassword(arrival.password) ?? arrival.made,
    ));
  }
}
