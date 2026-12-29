import "package:caffeine/caffeine.dart";
import "package:fast_immutable_collections/fast_immutable_collections.dart";
import "package:flutter/services.dart";
import "package:ownsecret/app/store/foregrounds.dart";
import "package:ownsecret/entries/model/entry.dart";
import "package:ownsecret/entries/model/opening.dart";
import "package:ownsecret/entries/store/entries.dart";
import "package:ownsecret/fill/model/arrival.dart";
import "package:ownsecret/fill/model/filler.dart";
import "package:ownsecret/fill/model/filling.dart";
import "package:ownsecret/fill/model/login.dart";
import "package:ownsecret/fill/model/login_fields.dart";
import "package:ownsecret/fill/model/public_suffixes.dart";
import "package:ownsecret/session/model/session.dart";
import "package:ownsecret/session/store/session.dart";

final fillingLooked = Event<void>();

final fillingAsked = Event<void>();

final pickForgotten = Event<Pick>();

final filler = Store<Filler>.accum(
  (_) => PlatformFiller.isHere ? const PlatformFiller() : const NoFiller(),
);

final suffixesRead = Event<void>();

final publicSuffixes = Store<PublicSuffixes?>.accum((ctx) {
  ctx.on(suffixesRead).drop((_) async* {
    final listed = await rootBundle.loadString(PublicSuffixes.asset);
    yield (_) => PublicSuffixes.of(listed);
  });
  suffixesRead(ctx);
  return null;
});

final filling = Store<Filling>.accum((ctx) {
  if (!ctx.read(filler).offered) {
    return const Filling();
  }
  final returns = ctx
      .read(foregrounds)
      .resumed
      .listen((_) => fillingLooked(ctx));
  ctx.on(ctx.dispose).parallel((_) async* {
    await returns.cancel();
  });

  ctx.on(fillingLooked).queue((_) => ctx._looking());

  ctx.on(entries).run((held) {
    if (held is EntriesRead) {
      fillingLooked(ctx);
    }
  });

  ctx.on(fillingAsked).drop((_) async* {
    try {
      await ctx.read(filler).turnOn();
      fillingLooked(ctx);
    } on Object catch (error) {
      yield (now) => now.failing(FillTrouble.of(error));
    }
  });

  ctx.on(pickForgotten).queue((pick) async* {
    await ctx.read(filler).forget(pick);
    yield* ctx._looking();
  });

  ctx.on(sessionErased).queue((_) async* {
    await ctx.read(filler).wipe();
    yield (_) => const Filling();
  });

  ctx.on(session).parallel((held) async* {
    if (held is! SessionSignedIn) {
      yield (now) => now.sealed;
    }
  });

  fillingLooked(ctx);
  return const Filling();
});

extension on StoreAcc<Filling> {
  Stream<Edit<Filling>> _looking() async* {
    final asked = read(filler);
    try {
      final state = await asked.state();
      final logins = _logins();
      final keeping =
          logins != null &&
          (state == FillerState.empty ||
              state == FillerState.on && !current.stands(logins));
      if (keeping) {
        await asked.keep(logins);
      }
      final waiting = await asked.waiting();
      final picks = await asked.picks();
      yield (now) => Filling(
        state: keeping ? FillerState.on : state,
        waiting: waiting,
        picks: picks,
        kept: keeping ? logins : now.kept,
      );
    } on Object catch (error) {
      yield (now) => now.failing(FillTrouble.of(error));
    }
  }

  IList<Login>? _logins() => switch (read(entries)) {
    EntriesRead(:final entries, :final unopened)
        when !(read(session).held?.isBehind(unopened) ?? true) =>
      entries
          .map((entry) => entry.content.login(entry.entryId))
          .nonNulls
          .toIList(),
    _ => null,
  };
}

extension FillTrouble on Object {
  static String of(Object error) => switch (error) {
    PlatformException(:final String message) => message,
    _ => "Filling in does not work on this device: ${error.runtimeType}.",
  };
}
