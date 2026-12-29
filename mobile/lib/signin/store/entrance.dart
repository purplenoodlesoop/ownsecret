import "package:caffeine/caffeine.dart";
import "package:ownsecret/session/model/session.dart";
import "package:ownsecret/session/store/session.dart";
import "package:ownsecret/signin/model/entrance.dart";

final entranceOpened = Event<Entrance>();

final entranceReturned = Event<String>();

final entrance = Store<Entrance>.accum((ctx) {
  ctx
    ..on(entranceOpened).set((opened) => opened)
    ..on(entranceReturned).set((_) => const Entrance.signingIn())
    ..on(session).parallel((held) async* {
      if (held is SessionSignedIn) {
        yield (_) => const Entrance.signingIn();
      }
    });
  return const Entrance.signingIn();
});
