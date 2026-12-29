import "package:caffeine/caffeine.dart";
import "package:fast_immutable_collections/fast_immutable_collections.dart";
import "package:ownsecret/cipher/model/keys.dart";
import "package:ownsecret/devices/model/approvals.dart";
import "package:ownsecret/devices/store/approvals.dart";
import "package:ownsecret/devices/store/cut_off.dart";
import "package:ownsecret/entries/model/entry.dart";
import "package:ownsecret/entries/store/entries.dart";
import "package:ownsecret/entries/store/search.dart";
import "package:ownsecret/phrase/model/recovery_phrase.dart";
import "package:ownsecret/session/model/session.dart";
import "package:ownsecret/session/store/session.dart";
import "package:ownsecret/signin/model/joining.dart";
import "package:ownsecret/signin/store/joining.dart";
import "package:ownsecret/signin/store/sign_in.dart";
import "package:ownsecret/signup/model/sign_up.dart";
import "package:ownsecret/signup/store/sign_up.dart";

import "harness.dart";

final class Holder {
  const Holder({
    required this.email,
    required this.phrase,
    required this.secrets,
    required this.device,
  });

  final String email;

  final RecoveryPhrase phrase;

  final AccountSecrets secrets;

  final Device device;
}

extension ScopeSteps on Scope {
  Future<S> until<T, S extends T>(
    Store<T> store, {
    bool Function(S)? where,
    Duration within = Harness.patience,
  }) async {
    final deadline = DateTime.now().add(within);
    while (DateTime.now().isBefore(deadline)) {
      final held = read(store);
      if (held is S && (where == null || where(held))) {
        return held;
      }
      await Future<void>.delayed(Harness.glance);
    }
    throw StateError("$store never came to a $S");
  }

  Future<S> after<T, S extends T>(
    Store<T> store,
    void Function() ask, {
    bool Function(S)? where,
  }) {
    final coming = stream(store)
        .where((held) => held is S && (where == null || where(held)))
        .cast<S>()
        .first
        .timeout(Harness.patience);
    ask();
    return coming;
  }

  Future<RecoveryPhrase> signUpWith(String email) async {
    signUpEmailTyped(this, email);
    signUpServerTyped(this, Harness.server.text);
    signUpSubmitted(this);
    final shown = await until<SignUp, SignUpReading>(signUp);
    signUpPhraseKept(this);
    await giveTheWordsBack(shown.phrase);
    await until<Session, SessionSignedIn>(session);
    return shown.phrase;
  }

  Future<void> giveTheWordsBack(RecoveryPhrase phrase) async {
    final asked = await until<SignUp, SignUpConfirming>(signUp);
    for (final word in asked.words) {
      signUpWordTyped(
        this,
        AskedWord(position: word.position, typed: phrase.words[word.position]),
      );
    }
    await until<SignUp, SignUpConfirming>(
      signUp,
      where: (held) => phrase.cameBack(held.words),
    );
    signUpConfirmed(this);
  }

  void cutOffWith(String deviceId, String words) {
    cutOffAsked(this, (deviceId: deviceId, name: "the other device"));
    cutOffWordsTyped(this, words);
    cutOffSubmitted(this);
  }

  Future<void> joinAs(Scope approving, String email) async {
    signInServerTyped(this, Harness.server.text);
    signInEmailTyped(this, email);
    signInJoinAsked(this);
    await until<Joining, JoiningWaiting>(joining);
    final asked = await approving.until<Approvals, Approvals>(
      approvals,
      where: (held) => held.waiting.isNotEmpty,
    );
    joinAnswered(approving, JoinAnswer.approved(asked.waiting.single.request));
    await until<Session, SessionSignedIn>(session);
  }

  IList<VaultEntry> get entryRows =>
      read(listed).whereType<ListedRow>().map((row) => row.entry).toIList();

  IList<VaultInvitation> get invitedRows =>
      read(listed)
          .whereType<InvitedRow>()
          .map((row) => row.invitation)
          .toIList();
}

extension DeviceSteps on Device {
  IList<VaultEntry> get entriesHeld => scope.read(entries).held;

  IList<VaultInvitation> get invitations => scope.read(entries).waiting;

  Future<IList<VaultEntry>> untilListed(
    bool Function(IList<VaultEntry> held) where,
  ) async {
    await Harness.waitUntil(
      () => where(entriesHeld),
      "the list never came to what was asked of it",
    );
    return entriesHeld;
  }

  Future<IList<VaultInvitation>> untilInvited(
    bool Function(IList<VaultInvitation> held) where,
  ) async {
    await Harness.waitUntil(
      () => where(invitations),
      "the invitations never came to what was asked of them",
    );
    return invitations;
  }
}
