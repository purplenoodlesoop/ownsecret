import "package:caffeine/caffeine.dart";
import "package:ownsecret/address/model/pair.dart";
import "package:ownsecret/address/store/served_from.dart";
import "package:ownsecret/signin/model/entrance.dart";
import "package:ownsecret/signin/model/joining.dart";
import "package:ownsecret/signin/model/sign_in.dart";
import "package:ownsecret/signin/store/entrance.dart";
import "package:ownsecret/signin/store/joining.dart";

final signInServerTyped = Event<String>();

final signInEmailTyped = Event<String>();

final signInJoinAsked = Event<void>();

final signInForm = Store<SignInForm>.accum((ctx) {
  ctx.on(signInServerTyped).set((text) => ctx.current.withServer(text));
  ctx.on(signInEmailTyped).set((text) => ctx.current.withEmail(text));
  ctx.on(entranceReturned).set((reason) => ctx.current.refusedWith(reason));
  ctx.on(entranceOpened).parallel((opened) async* {
    if (opened is EntranceSigningIn) {
      yield (now) => SignInForm(server: now.server, email: now.email);
    }
  });
  ctx.on(signInJoinAsked).drop((_) async* {
    switch (PairResult.read(ctx.current.email, ctx.current.server)) {
      case PairRefused(:final reason):
        yield (now) => now.refusedWith(reason);
      case Paired(:final pair):
        joinStepped(ctx, JoinStep.asked(pair));
    }
  });
  return SignInForm(server: ctx.read(servedFrom));
});
