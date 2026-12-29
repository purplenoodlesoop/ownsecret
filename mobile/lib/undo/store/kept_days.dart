import "package:caffeine/caffeine.dart";
import "package:ownsecret/client/store/connection.dart";
import "package:ownsecret/entries/model/vault.dart";
import "package:ownsecret/entries/store/entries.dart";
import "package:ownsecret/session/store/session.dart";

final _keptDaysAsked = Event<void>();

final keptDays = Store<int>.accum((ctx) {
  ctx.on(_keptDaysAsked).restart((_) async* {
    final talking = ctx.read(vault);
    if (talking == null || ctx.read(session).held?.isFormer != false) {
      yield (_) => 0;
      return;
    }
    try {
      final days = await talking.keptDays();
      yield (_) => days;
    } on VaultFailure catch (_) {
      return;
    }
  });
  ctx.on(entriesSeen).run((_) => _keptDaysAsked(ctx));
  _keptDaysAsked(ctx);
  return 0;
});
