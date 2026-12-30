import "package:caffeine/caffeine.dart";
import "package:ownsecret/address/model/server_address.dart";
import "package:ownsecret/address/store/served_from.dart";
import "package:ownsecret/app/store/foregrounds.dart";
import "package:ownsecret/server/store/asking.dart";
import "package:ownsecret/session/model/reach.dart";
import "package:ownsecret/session/model/session.dart";
import "package:ownsecret/session/store/session.dart";

final settlingAsked = Event<void>();

final settledForgotten = Event<void>();

final settled = Store<ServerAddress?>.accum((ctx) {
  final returns = ctx
      .read(foregrounds)
      .resumed
      .listen((_) => settlingAsked(ctx));
  ctx.on(ctx.dispose).parallel((_) async* {
    await returns.cancel();
  });
  ctx.on(session).run((_) => settlingAsked(ctx));
  ctx.on(reach).run((now) {
    if (now is ReachReachable) {
      settlingAsked(ctx);
    }
  });
  ctx.on(settlingAsked).drop((_) => ctx._settling());
  ctx.on(settledForgotten).set((_) => null);
  ctx.on(sessionWiped).set((_) => null);
  settlingAsked(ctx);
  return null;
});

extension on StoreAcc<ServerAddress?> {
  Stream<Edit<ServerAddress?>> _settling() async* {
    final held = read(session);
    if (held is! SessionSignedIn) {
      return;
    }
    final address = held.account.unsettled;
    if (address == null) {
      return;
    }
    final same = address.reaches(held.account.server);
    if (!same && !await _isProven(address, held)) {
      return;
    }
    final now = read(session);
    if (now is! SessionSignedIn || now.account != held.account) {
      return;
    }
    sessionKept(
      this,
      now.copyWith(
        account: now.account.settledAt(same ? now.account.server : address),
      ),
    );
    if (!same) {
      yield (_) => address;
    }
  }

  Future<bool> _isProven(ServerAddress address, SessionSignedIn held) async {
    if (read(servedFrom).isNotEmpty) {
      return false;
    }
    try {
      return await nameAt(address) == await nameAt(held.account.server) &&
          await deviceAt(address, held) == held.account.deviceId;
    } on Object catch (_) {
      return false;
    }
  }
}
