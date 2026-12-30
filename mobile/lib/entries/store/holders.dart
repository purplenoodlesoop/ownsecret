import "package:caffeine/caffeine.dart";
import "package:fast_immutable_collections/fast_immutable_collections.dart";
import "package:ownsecret/entries/model/holding.dart";
import "package:ownsecret/session/model/session.dart";
import "package:ownsecret/session/store/session.dart";

final holdersSeen = Event<({String entryId, Holding holding})>();

final holders = Store<IMap<String, Holding>>.accum((ctx) {
  ctx
      .on(holdersSeen)
      .set(
        (seen) => ctx.read(session) is SessionSignedIn
            ? ctx.current.add(seen.entryId, seen.holding)
            : ctx.current,
      );
  ctx.on(session).parallel((held) async* {
    if (held is! SessionSignedIn) {
      yield (_) => const IMapConst<String, Holding>({});
    }
  });
  return const IMapConst<String, Holding>({});
});
