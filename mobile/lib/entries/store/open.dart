import "package:caffeine/caffeine.dart";

final openEntryId = Store<String>.accum((_) => "");

final openEntryShared = Store<bool>.accum((_) => false);
