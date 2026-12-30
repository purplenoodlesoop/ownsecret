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
      switch (held) {
        case SessionSignedIn():
          yield (_) => const Entrance.signingIn();
        case SessionSignedOut(begun: _?):
          yield (_) => const Entrance.signingUp();
        case SessionSignedOut() || SessionUnread():
          return;
      }
    });
  return switch (ctx.read(session)) {
    SessionSignedOut(begun: _?) => const Entrance.signingUp(),
    _ => const Entrance.signingIn(),
  };
});
