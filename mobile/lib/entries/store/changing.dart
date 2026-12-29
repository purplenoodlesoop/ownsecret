import "package:caffeine/caffeine.dart";
import "package:ownsecret/entries/store/draft.dart";
import "package:ownsecret/entries/store/open.dart";
import "package:ownsecret/entries/store/writes.dart";

final changeAsked = Event<bool>();

final _changeBegun = Store<bool>.accum((ctx) {
  ctx.on(changeAsked).set((asked) => asked);
  ctx.on(entryKept).parallel((kept) async* {
    if (kept.entryId == ctx.read(openEntryId) &&
        kept.content == ctx.read(draft).content) {
      yield (_) => false;
    }
  });
  return false;
});

final changing = Store<bool>.derive(
  (source) =>
      !source.read(openEntryShared) &&
      (source.read(_changeBegun) || !source.read(draft).written),
);

final changingStores = <StoreOverride>{changeAsked, _changeBegun, changing};
