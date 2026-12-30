import "package:caffeine/caffeine.dart";
import "package:flutter/foundation.dart";
import "package:ownsecret/address/store/served_from.dart";
import "package:ownsecret/cipher/store/cipher.dart";
import "package:ownsecret/session/model/browser_passkeys.dart";
import "package:ownsecret/session/model/device_name.dart";
import "package:ownsecret/session/model/device_names.dart";
import "package:ownsecret/session/model/device_store.dart";
import "package:ownsecret/session/model/kept.dart";
import "package:ownsecret/session/model/passkey_device_store.dart";
import "package:ownsecret/session/model/reach.dart";
import "package:ownsecret/session/model/secure_device_store.dart";
import "package:ownsecret/session/model/session.dart";
import "package:ownsecret/session/store/enforcement.dart";
import "package:ownsecret/unlock/model/unlock.dart";
import "package:ownsecret/unlock/store/answered.dart";
import "package:ownsecret/unlock/store/unlock.dart";

final sessionRead = Event<void>();

final sessionKept = Event<SessionSignedIn>();

final sessionTaken = Event<SessionSignedIn>();

final sessionWiped = Event<void>();

final sessionErased = Event<void>();

final sessionSealed = Event<void>();

final sessionForgotten = Event<void>();

final reachObserved = Event<Reach>();

final deviceNameRead = Event<void>();

final deviceStore = Store<DeviceStore>.accum(
  (ctx) => kIsWeb
      ? PasskeyDeviceStore(
          cipher: ctx.read(cipher),
          passkeys: const BrowserPasskeys(),
          shelf: const BrowserShelf(),
        )
      : SecureDeviceStore(
          cipher: ctx.read(cipher),
          enforcement: ctx.read(storeEnforcement),
        ),
);

final deviceNames = Store<DeviceNames>.accum((_) => PlatformDeviceNames());

final session = Store<Session>.accum((ctx) {
  ctx.on(sessionRead).restart((_) async* {
    if (ctx.read(unlock) is! UnlockOpened) {
      return;
    }
    switch (await ctx.read(deviceStore).read()) {
      case KeptRead(:final held):
        storeAnswered(ctx);
        yield (now) => switch (held) {
          SessionSignedOut(begun: _?) when now is SessionSignedIn => now,
          _ => held.servedFrom(ctx.read(servedFrom)),
        };
      case KeptRefused():
        unlockRefused(ctx);
    }
  });
  ctx.on(sessionKept).queue((kept) async* {
    await ctx.read(deviceStore).keep(kept);
    yield (_) => kept;
  });
  ctx.on(sessionTaken).parallel((kept) async* {
    if (ctx.read(unlock) is UnlockOpened) {
      yield (_) => kept;
    }
  });
  ctx.on(sessionWiped).drop((_) async* {
    final kept = ctx.read(deviceStore);
    final leaving = ctx.current;
    if (leaving is SessionSignedIn &&
        await kept.holdsAnother(leaving.account.deviceId)) {
      yield (_) => const Session.unread();
      sessionRead(ctx);
      return;
    }
    await kept.wipe();
    sessionErased(ctx);
    yield (_) => const Session.signedOut();
  });
  ctx.on(sessionSealed).set((_) => const Session.unread());
  ctx.on(sessionForgotten).drop((_) async* {
    final kept = ctx.read(deviceStore);
    if (!kept.forgettable || ctx.read(unlock) is! UnlockRefused) {
      return;
    }
    await kept.wipe();
    sessionWiped(ctx);
    unlockForgotten(ctx);
  });
  ctx.on(unlock).run((open) {
    switch (open) {
      case UnlockOpened():
        sessionRead(ctx);
      case UnlockLocked():
      case UnlockRefused():
        sessionSealed(ctx);
    }
  });
  if (ctx.read(unlock) is UnlockOpened) {
    sessionRead(ctx);
  }
  return const Session.unread();
});

final signedIn = session.select((held) => held is SessionSignedIn);

final reach = Store<Reach>.accum((ctx) {
  ctx.on(reachObserved).set((seen) => seen);
  return const Reach.untried();
});

final accountChanges = Store<AccountChanges>.derive(
  (source) => switch (source.read(reach)) {
    ReachReachable() => const AccountChanges.allowed(),
    final Reach away => AccountChanges.blocked(away.reason),
  },
);

final deviceName = Store<DeviceName>.accum((ctx) {
  ctx.on(deviceNameRead).drop((_) async* {
    final awaited = await ctx.read(deviceNames).read();
    yield (_) => DeviceName.known(awaited);
  });
  deviceNameRead(ctx);
  return const DeviceName.unread();
});
