import "package:caffeine/caffeine.dart";
import "package:ownsecret/devices/model/cut_off.dart";
import "package:ownsecret/devices/model/leaving.dart";
import "package:ownsecret/devices/store/cut_off.dart";
import "package:ownsecret/devices/store/leaving.dart";
import "package:ownsecret/fill/store/placeless.dart";
import "package:ownsecret/phrase/store/recognition.dart";
import "package:ownsecret/renewal/model/renewal_ask.dart";
import "package:ownsecret/renewal/store/renewal_ask.dart";
import "package:ownsecret/session/model/session.dart";
import "package:ownsecret/session/store/session.dart";
import "package:ownsecret/signin/model/entrance.dart";
import "package:ownsecret/signin/model/joining.dart";
import "package:ownsecret/signin/model/recovery.dart";
import "package:ownsecret/signin/store/entrance.dart";
import "package:ownsecret/signin/store/joining.dart";
import "package:ownsecret/signin/store/recovery.dart";
import "package:ownsecret/signin/store/sign_in.dart";
import "package:ownsecret/signup/model/sign_up.dart";
import "package:ownsecret/signup/store/sign_up.dart";

final entering = Store<bool>.derive(
  (source) =>
      source.read(session) is! SessionSignedIn &&
      (source.read(joining) is! JoiningIdle ||
          switch (source.read(entrance)) {
            EntranceSigningIn() => false,
            EntranceSigningUp() => switch (source.read(signUp)) {
              SignUpAsking(:final email) => email.isNotEmpty,
              SignUpChecking() ||
              SignUpReading() ||
              SignUpConfirming() ||
              SignUpCreating() ||
              SignUpGoingOn() => true,
            },
            EntranceJoining() => true,
            EntranceRecovering() => switch (source.read(recovery)) {
              RecoveryTyping(:final words) => words.isNotEmpty,
              RecoveryWorking() => true,
            },
          }),
);

final addressTyped = Store<bool>.derive((source) {
  final form = source.read(signInForm);
  return source.read(session) is! SessionSignedIn &&
      (form.email.isNotEmpty || form.server.isNotEmpty);
});

final phraseGiven = Store<bool>.derive(
  (source) =>
      source.read(recognition).words.isNotEmpty ||
      switch (source.read(cutOff)) {
        CutOffAsking(:final words) => words.isNotEmpty,
        CutOffWorking() => true,
        CutOffNone() => false,
      } ||
      switch (source.read(renewalAsk)) {
        RenewalAsking(:final words) => words.isNotEmpty,
        RenewalGiving() => true,
        RenewalIdle() ||
        RenewalDue() ||
        RenewalPutAside() ||
        RenewalHeld() => false,
      },
);

final accountLeaving = leaving.select((now) => now is LeavingGoing);

final websiteBegun = Store<bool>.derive((source) {
  final typed = source.read(websitesTyped);
  final proposed = source.read(websitesProposed);
  return source.read(placelessEntries).any((entry) {
    final shown = proposed[entry.entryId] ?? "";
    return (typed[entry.entryId] ?? shown) != shown;
  });
});
