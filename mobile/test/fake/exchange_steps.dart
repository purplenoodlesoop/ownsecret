import "dart:math";

import "package:caffeine/caffeine.dart";
import "package:fast_immutable_collections/fast_immutable_collections.dart";
import "package:flutter_test/flutter_test.dart";
import "package:ownsecret/cipher/model/cipher.dart";
import "package:ownsecret/contacts/model/contacts_held.dart";
import "package:ownsecret/contacts/store/contacts.dart";
import "package:ownsecret/contacts/store/digits.dart";
import "package:ownsecret/gen/ownsecret/v1/common.pb.dart" as pb;
import "package:ownsecret/phrase/model/recovery_phrase.dart";
import "package:ownsecret/session/model/session.dart";
import "package:ownsecret/session/store/session.dart";
import "package:ownsecret/share/model/share.dart";
import "package:ownsecret/share/store/shares.dart";
import "package:ownsecret/signin/store/recovery.dart";

import "harness.dart";
import "held.dart";
import "sharing.dart";
import "steps.dart";

extension Exchanging on Sharing {
  Future<String> hersFor(Scope shares, String email) async =>
      (await shares.until<IMap<String, String>, IMap<String, String>>(
        recipientDigits,
        where: (held) => held.containsKey(email),
      ))[email]!;

  Future<String> hisFor(Device device, String entryId) async =>
      (await device.scope.until<IMap<String, String>, IMap<String, String>>(
        invitationDigits,
        where: (held) => held.containsKey(entryId),
      ))[entryId]!;

  Future<({String hers, String his})> digitsOf(String invited) async {
    final shares = sharesOn(hers);
    return (
      hers: await hersFor(shares, invited),
      his: await hisFor(his, entryId),
    );
  }

  Future<void> remembered(Device device, String email) =>
      device.scope.until<ContactsHeld, ContactsRead>(
        contacts,
        where: (held) => held.contacts.knownAs(email) != null,
      );

  Future<void> bothRemember() async {
    await remembered(hers, bob.email);
    await remembered(his, ann.email);
  }

  Future<Invite> invitedFrom(Device from, String entryId, String email) async {
    await pumpEventQueue();
    return from.scope.after<Invite, Invite>(
      invite,
      () => inviteAsked(from.scope, (entryId: entryId, email: email)),
      where: (held) => held is! InviteWorking,
    );
  }

  FakeShare? shareOf(String owner, String entryId, String email) =>
      harness.world.sharedOf((owner, entryId))[email];
}

extension WorldPosing on World {
  Future<void> reidentified(String email, {int seed = 300}) async {
    final account = byEmail(email)!;
    final secrets = await cipher.accountSecretsOf(
      RecoveryPhrase.mint(Random(seed)),
    );
    final seedKey = cipher.mintKey();
    final accountKey = await cipher.sealingKeyOf(seedKey);
    accounts[account.email] = FakeAccount(
      id: account.id,
      email: account.email,
      identity: pb.AccountIdentity(
        signingKey: secrets.identity.signingKey.value,
        sealingKey: secrets.identity.sealingKey.value,
      ),
      recoverySealed: account.recoverySealed,
      accountKey: accountKey.value,
      devices: account.devices,
      joins: account.joins,
    );
    proofs[account.email] = (await cipher.accountKeyProofOf(
      secrets,
      accountKey,
    )).value;
  }

  void unproven(String email) => proofs.remove(World.folded(email));
}

extension Recovering on Scope {
  Future<void> recoveredWith(RecoveryPhrase phrase) async {
    recoveryServerTyped(this, Harness.server.text);
    recoveryWordsTyped(this, phrase.text);
    recoverySubmitted(this);
    await until<Session, SessionSignedIn>(session);
  }
}
