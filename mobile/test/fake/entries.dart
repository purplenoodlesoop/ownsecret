import "dart:math";

import "package:caffeine/caffeine.dart";
import "package:fast_immutable_collections/fast_immutable_collections.dart";
import "package:ownsecret/cipher/model/entry_content.dart";
import "package:ownsecret/entries/model/entry.dart";
import "package:ownsecret/entries/store/writes.dart";

import "harness.dart";
import "steps.dart";

extension Named on String {
  EntryContent named([String key = "", String value = ""]) => EntryContent(
    name: this,
    fields: IList<EntryField>([EntryField(key: key, value: value)]),
  );
}

extension Saving on Device {
  Future<String> saved(EntryContent content, int seed) async {
    final entryId = VaultEntry.mintId(Random(seed));
    entrySaved(scope, (entryId: entryId, content: content));
    await untilListed((held) => held.any((entry) => entry.entryId == entryId));
    return entryId;
  }
}
