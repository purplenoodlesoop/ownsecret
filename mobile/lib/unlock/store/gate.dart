import "package:caffeine/caffeine.dart";
import "package:ownsecret/session/model/session.dart";
import "package:ownsecret/session/store/session.dart";
import "package:ownsecret/unlock/model/gate.dart";
import "package:ownsecret/unlock/model/unlock.dart";
import "package:ownsecret/unlock/store/unlock.dart";

final gate = Store<Gate>.derive(
  (source) => switch (source.read(unlock)) {
    UnlockOpened() when source.read(session) is SessionUnread => Gate.waiting,
    UnlockOpened() => Gate.open,
    UnlockLocked() => Gate.waiting,
    UnlockRefused() => Gate.refused,
  },
);
