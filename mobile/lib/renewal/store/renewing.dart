import "package:caffeine/caffeine.dart";
import "package:ownsecret/cipher/store/cipher.dart";
import "package:ownsecret/client/store/connection.dart";
import "package:ownsecret/devices/model/own_device.dart";
import "package:ownsecret/entries/model/vault.dart";
import "package:ownsecret/entries/store/entries.dart";
import "package:ownsecret/gen/ownsecret/v1/sync.pb.dart";
import "package:ownsecret/renewal/model/standing.dart";
import "package:ownsecret/session/model/reach.dart";
import "package:ownsecret/session/model/session.dart";
import "package:ownsecret/session/store/material.dart";
import "package:ownsecret/session/store/session.dart";
import "package:ownsecret/sync/store/watch.dart";

final deviceRenewalAsked = Event<void>();

final renewing = Store<Standing>.accum((ctx) {
  ctx
    ..on(accountSeenAhead).set((_) => Standing.behind)
    ..on(session).set(
      (held) => held.held?.isFormer ?? false ? ctx.current : Standing.current,
    )
    ..on(accountSeenAhead).run((_) => deviceRenewalAsked(ctx))
    ..on(entriesSeen).run((_) => deviceRenewalAsked(ctx))
    ..on(session).run((_) => deviceRenewalAsked(ctx))
    ..on(syncOpened).run((_) => deviceRenewalAsked(ctx))
    ..on(syncChanged).run((change) {
      if (change.change is WatchResponseChangeDevicesWritten) {
        deviceRenewalAsked(ctx);
      }
    })
    ..on(deviceRenewalAsked).restart((_) async* {
      await ctx._renew();
    });
  deviceRenewalAsked(ctx);
  return Standing.current;
});

extension on StoreAcc<Standing> {
  Future<void> _renew() async {
    final held = read(session);
    final talking = read(vault);
    if (held is! SessionSignedIn || talking == null) {
      return;
    }
    try {
      if (!await talking.takesPresentKeys()) {
        return;
      }
      if (held.device.sealingSeed == null) {
        await withPresentKey(held);
        return;
      }
      final own = OwnDevice(vault: talking, keys: read(cipher), held: held);
      await own.welcoming(await own.known());
    } on VaultFailure catch (failure) {
      if (failure.problem == VaultProblem.unreachable) {
        reachObserved(this, Reach.unreachable(failure.reason));
      }
    }
  }
}
