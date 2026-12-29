import "package:caffeine/caffeine.dart";
import "package:ownsecret/contacts/model/exchanging.dart";
import "package:ownsecret/contacts/store/exchange_steps.dart";
import "package:ownsecret/entries/store/entries.dart";
import "package:ownsecret/gen/ownsecret/v1/sync.pb.dart";
import "package:ownsecret/session/model/session.dart";
import "package:ownsecret/session/store/session.dart";
import "package:ownsecret/sync/store/watch.dart";

final exchangeLooked = Event<void>();

final exchangeForgotten = Event<void>();

final exchange = Store<Exchanging>.accum((ctx) {
  ctx.on(exchangeLooked).queue((_) async* {
    yield* ctx.taking(ctx.read(entries).waiting);
  });
  ctx.on(entries).run((_) => exchangeLooked(ctx));
  ctx.on(syncChanged).queue((change) async* {
    if (change.change case WatchResponseChangeSharesWritten(
      :final sharesWritten,
    )) {
      yield* ctx.revealing(sharesWritten.entryId, sharesWritten.recipients);
    }
  });
  ctx.on(syncOpened).queue((_) async* {
    yield* ctx.catchingUp();
  });
  ctx.on(exchangeForgotten).set((_) => ctx.current.forgotten);
  ctx.on(session).parallel((held) async* {
    if (held is! SessionSignedIn) {
      yield (_) => const Exchanging();
    }
  });
  exchangeLooked(ctx);
  return const Exchanging();
});
