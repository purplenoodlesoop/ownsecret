import "dart:async";

import "package:caffeine/caffeine.dart";
import "package:ownsecret/app/router.dart";
import "package:ownsecret/session/model/session.dart";
import "package:ownsecret/session/store/session.dart";

final router = Store<AppRouter>.accum((ctx) {
  final held = AppRouter();
  ctx.on(session).run((now) {
    if (now is SessionSignedOut && held.isPastTheRoot) {
      unawaited(held.replaceAll([const RootRoute()]));
    }
  });
  return held;
});
