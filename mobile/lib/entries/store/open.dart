import "package:caffeine/caffeine.dart";
import "package:ownsecret/entries/model/kind.dart";

final openEntryId = Store<String>.accum((_) => "");

final openEntryKind = Store<EntryKind>.accum((_) => EntryKind.other);

final openEntryShared = Store<bool>.accum((_) => false);
