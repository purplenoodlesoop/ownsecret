import "package:caffeine/caffeine.dart";
import "package:ownsecret/app/foregrounds.dart";

final foregrounds = Store<Foregrounds>.accum((ctx) {
  final held = PlatformForegrounds();
  ctx.on(ctx.dispose).parallel((_) async* {
    await held.close();
  });
  return held;
});
