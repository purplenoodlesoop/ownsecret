import "package:caffeine/caffeine.dart";

final storeAnswered = Event<void>();

final storeHasAnswered = Store<bool>.accum((ctx) {
  ctx.on(storeAnswered).set((_) => true);
  return false;
});
