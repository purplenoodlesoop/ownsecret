import "package:fast_immutable_collections/fast_immutable_collections.dart";
import "package:ownsecret/cipher/model/entry_content.dart";
import "package:ownsecret/entries/model/entry.dart";

typedef Imported = ({String id, EntryContent content});

typedef ImportStanding = ({bool clashes, IList<Imported> missing});

extension OwnedAlready on IList<Imported> {
  ImportStanding against(Entries held) {
    final mine = IMap.fromEntries([
      ...held.owned.map((entry) => MapEntry(entry.entryId, entry.content)),
      ...held.shut
          .where((entry) => !entry.shared)
          .map((entry) => MapEntry(entry.entryId, null)),
    ]);
    return (
      clashes: any(
        (entry) =>
            mine.containsKey(entry.id) && mine[entry.id] != entry.content,
      ),
      missing: where((entry) => !mine.containsKey(entry.id)).toIList(),
    );
  }
}
