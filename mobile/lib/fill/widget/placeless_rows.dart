import "package:caffeine/caffeine.dart";
import "package:flutter/material.dart";
import "package:flutter_caffeine/flutter_caffeine.dart";
import "package:ownsecret/entries/model/entry.dart";
import "package:ownsecret/entries/store/writes.dart";
import "package:ownsecret/fill/model/login_fields.dart";
import "package:ownsecret/fill/model/site.dart";
import "package:ownsecret/fill/store/placeless.dart";
import "package:ownsecret/fill/widget/filling_screen.dart";
import "package:ownsecret/session/model/reach.dart";
import "package:ownsecret/session/store/session.dart";

class PlacelessRows extends StatelessWidget {
  const PlacelessRows({super.key});

  @override
  Widget build(BuildContext context) {
    final placeless = context.state(placelessEntries);
    return placeless.isEmpty
        ? const SizedBox.shrink()
        : Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const FillingHeading("Entries with no website"),
              const Text(
                "They hold a password and are offered on no site until they "
                "say which one is theirs.",
              ),
              for (final entry in placeless)
                _PlacelessRow(key: ValueKey(entry.entryId), entry: entry),
            ],
          );
  }
}

class _PlacelessRow extends StatelessWidget {
  const _PlacelessRow({required this.entry, super.key});

  final VaultEntry entry;

  @override
  Widget build(BuildContext context) {
    final scope = Caffeine.of(context);
    final allowed = context.state(accountChanges) is ChangesAllowed;
    final suggested = entry.content.suggested?.host ?? "";
    final typed = context.state(websitesTyped)[entry.entryId] ?? suggested;
    return Padding(
      padding: const EdgeInsets.only(top: 12),
      child: Row(
        spacing: 8,
        children: [
          Expanded(
            child: TextFormField(
              initialValue: suggested,
              autocorrect: false,
              enableSuggestions: false,
              keyboardType: TextInputType.url,
              onChanged: (address) => websiteTyped(scope, (
                entryId: entry.entryId,
                address: address,
              )),
              decoration: InputDecoration(
                labelText: entry.title,
                hintText: "https://example.org",
                border: const OutlineInputBorder(),
              ),
            ),
          ),
          IconButton(
            onPressed: allowed && Site.of(typed) != null
                ? () => entrySaved(scope, (
                    entryId: entry.entryId,
                    content: entry.content.placedAt(typed.trim()),
                  ))
                : null,
            icon: const Icon(Icons.check),
            tooltip: "Save website",
          ),
        ],
      ),
    );
  }
}
