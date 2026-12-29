import "package:caffeine/caffeine.dart";
import "package:fast_immutable_collections/fast_immutable_collections.dart";
import "package:ownsecret/entries/model/write.dart";
import "package:ownsecret/entries/store/writes.dart";
import "package:ownsecret/transfer/model/transfer.dart";
import "package:ownsecret/transfer/store/transfer.dart";

final changingBegun = Event<Object>();

final changingEnded = Event<Object>();

final beingChanged = Store<ISet<Object>>.accum((ctx) {
  ctx.on(changingBegun).set((page) => ctx.current.add(page));
  ctx.on(changingEnded).set((page) => ctx.current.remove(page));
  return const ISetConst<Object>({});
});

final calm = Store<bool>.derive(
  (source) =>
      source.read(beingChanged).isEmpty &&
      source.read(write) is! WriteWorking &&
      switch (source.read(transfer)) {
        TransferWorking() || TransferNeeding() => false,
        TransferIdle() || TransferDone() || TransferFailed() => true,
      },
);
