import "package:caffeine/caffeine.dart";
import "package:fast_immutable_collections/fast_immutable_collections.dart";
import "package:ownsecret/entries/store/writes.dart";
import "package:ownsecret/fill/model/filling.dart";
import "package:ownsecret/fill/store/filling.dart";
import "package:ownsecret/session/model/session.dart";
import "package:ownsecret/session/store/session.dart";

final arrivalsAsked = Event<void>();

final arrivalAdded = Event<({String arrivalId, String entryId})>();

final arrivalDiscarded = Event<String>();

final _arrivalSettled = Event<({String arrivalId, String? entryId})>();

final arrivalsAdding = Store<IMap<String, String>>.accum((ctx) {
  ctx
      .on(arrivalAdded)
      .set((added) => ctx.current.add(added.entryId, added.arrivalId));
  ctx.on(entryKept).parallel((kept) async* {
    final arrivalId = ctx.current[kept.entryId];
    if (arrivalId != null) {
      _arrivalSettled(ctx, (arrivalId: arrivalId, entryId: kept.entryId));
      yield (now) => now.remove(kept.entryId);
    }
  });
  return const IMapConst<String, String>({});
});

final arrivals = Store<Arrivals>.accum((ctx) {
  ctx.read(arrivalsAdding);

  ctx.on(arrivalsAsked).drop((_) async* {
    try {
      final held = await ctx.read(filler).arrivals();
      yield (_) => Arrivals.opened(held);
    } on Object catch (error) {
      yield (_) => Arrivals.refused(FillTrouble.of(error));
    }
  });

  ctx
      .on(arrivalDiscarded)
      .run(
        (arrivalId) =>
            _arrivalSettled(ctx, (arrivalId: arrivalId, entryId: null)),
      );

  ctx.on(_arrivalSettled).queue((settled) async* {
    final entryId = settled.entryId;
    await ctx
        .read(filler)
        .settled(
          settled.arrivalId,
          pick: entryId == null
              ? null
              : ctx.current.arrival(settled.arrivalId)?.pickOf(entryId),
        );
    yield (now) => now.without(settled.arrivalId);
    fillingLooked(ctx);
  });

  ctx.on(session).parallel((held) async* {
    if (held is! SessionSignedIn) {
      yield (_) => const Arrivals.sealed();
    }
  });

  return const Arrivals.sealed();
});
