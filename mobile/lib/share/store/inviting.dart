import "package:caffeine/caffeine.dart";
import "package:ownsecret/address/model/email_address.dart";
import "package:ownsecret/cipher/model/bytes.dart";
import "package:ownsecret/cipher/model/cipher.dart";
import "package:ownsecret/cipher/model/identified.dart";
import "package:ownsecret/cipher/store/cipher.dart";
import "package:ownsecret/client/model/call_failure.dart";
import "package:ownsecret/client/store/connection.dart";
import "package:ownsecret/contacts/model/contacts.dart";
import "package:ownsecret/contacts/model/contacts_book.dart";
import "package:ownsecret/contacts/model/exchange.dart";
import "package:ownsecret/contacts/model/refusal.dart";
import "package:ownsecret/contacts/model/vouching.dart";
import "package:ownsecret/contacts/store/contacts.dart";
import "package:ownsecret/entries/model/entry.dart";
import "package:ownsecret/entries/model/vault.dart";
import "package:ownsecret/entries/store/entries.dart";
import "package:ownsecret/entries/store/rewriting.dart";
import "package:ownsecret/entries/store/writes.dart";
import "package:ownsecret/finishing/store/finishing.dart";
import "package:ownsecret/gen/ownsecret/v1/share.pb.dart" as pb;
import "package:ownsecret/session/model/reach.dart";
import "package:ownsecret/session/model/session.dart";
import "package:ownsecret/session/store/session.dart";
import "package:ownsecret/share/model/share.dart";
import "package:ownsecret/share/store/shares.dart";

extension Inviting on StoreAcc<Invite> {
  Future<Invite> inviting(
    String entryId,
    String typed, {
    bool anew = false,
  }) async {
    final talking = read(vault);
    final held = read(session);
    if (talking == null || held is! SessionSignedIn) {
      return Invite.failed(unheld("the invitation was sent"));
    }
    final address = EmailAddressResult.parse(typed);
    if (address is! EmailAddressAccepted) {
      return const Invite.failed("That is not an email address.");
    }
    final email = address.address.text;
    if (email.toLowerCase() == held.account.email.text.toLowerCase()) {
      return const Invite.failed("That is this account's own address.");
    }
    final known = read(entries).entry(entryId, shared: false);
    if (known == null) {
      return const Invite.failed("That entry is not this account's to share.");
    }
    final keys = read(cipher);
    final book = ContactsBook(
      vault: talking,
      keys: keys,
      material: held.material,
      accountId: held.account.accountId,
    );
    try {
      if (!await keys.provenOwn(
        held.material,
        await talking.accountKeyProof(),
      )) {
        throw const ShareRefusal.ownUnproven();
      }
      final found = await _vouched(keys, await talking.lookUp(email));
      if (held.material.isFormer && !found.identity.isFormer) {
        throw const ShareRefusal.ownNotMoved();
      }
      if (!held.material.isFormer && found.identity.isFormer) {
        throw const NotMoved();
      }
      final entry = await standingAfresh(entryId);
      final sealing = (
        entryKey: await keys.sealEntryKey(
          found.accountKey,
          entry.entryKey,
          entryId,
        ),
        name: await keys.sealEntryName(
          found.accountKey,
          entry.entryKey,
          entryId,
          entry.content.name,
        ),
      );
      contactsSeen(
        this,
        await book.settled(
          (fresh) => _sending(
            book,
            anew ? fresh.forgetting(email) : fresh,
            entry,
            email,
            found,
            sealing,
          ),
        ),
      );
      if (read(entries).entry(entryId, shared: false)?.entryKey !=
          entry.entryKey) {
        entryResealAsked(this, entryId);
      }
      recipientsAsked(this, entryId);
      return const Invite.idle();
    } on NotMoved catch (_) {
      return const Invite.failed(NotMoved.reason);
    } on UnsealableKey catch (_) {
      return const Invite.failed(UnsealableKey.reason);
    } on KeyChanged catch (_) {
      return Invite.keyChanged(entryId: entryId, email: email);
    } on ShareRefusal catch (refusal) {
      return Invite.failed(refusal.reason);
    } on VaultFailure catch (failure) {
      observing(failure);
      return Invite.failed(switch (failure.problem) {
        VaultProblem.noSuchAccount =>
          "No account is registered under that address.",
        VaultProblem.alreadyShared =>
          "That entry is already shared with them, or an invitation is "
              "already waiting.",
        VaultProblem.unreachable ||
        VaultProblem.stale ||
        VaultProblem.overtaken ||
        VaultProblem.gone ||
        VaultProblem.refused => failure.reason,
        VaultProblem.sealed => unheld(
          "the server said that the invitation was sent. Look whether it was",
        ),
      });
    } on Object catch (error) {
      return Invite.failed(CallFailure.unforeseen(error));
    }
  }

  void observing(VaultFailure failure) {
    if (failure.problem == VaultProblem.unreachable) {
      reachObserved(this, Reach.unreachable(failure.reason));
    }
  }

  Future<({Identified identity, Bytes accountKey})> _vouched(
    Cipher keys,
    pb.LookupRecipientResponse found,
  ) async {
    final identityKey = Bytes.of(found.identityKey);
    final accountKey = Bytes.of(found.accountKey);
    if (found.accountKeyProof.isEmpty) {
      throw const ShareRefusal.theirsUnproven();
    }
    if (!await keys.provesAccountKey(
      identityKey: identityKey,
      accountKey: accountKey,
      proof: Bytes.of(found.accountKeyProof),
    )) {
      throw const ShareRefusal.unheld();
    }
    return (
      identity: await keys.identified(identityKey),
      accountKey: accountKey,
    );
  }

  Future<ContactsRecord> _sending(
    ContactsBook book,
    ContactsRecord fresh,
    VaultEntry entry,
    String email,
    ({Identified identity, Bytes accountKey}) found,
    ({Bytes entryKey, Bytes name}) sealing,
  ) async {
    final remembered = fresh.contacts.knownAs(email);
    if (remembered != null && !remembered.admits(found.identity)) {
      throw const ShareRefusal.keyChanged();
    }
    final opening = remembered == null ? book.keys.mintOpening() : null;
    final invited = fresh.contacts
        .recognising(email, found.identity)
        .invitedTo(email);
    final changed = opening == null
        ? invited
        : invited.sending(
            Sent(
              entryId: entry.entryId,
              email: email.toLowerCase(),
              identityKey: found.identity.classical,
              fingerprint: found.identity.fingerprint,
              opening: opening,
            ),
          );
    final written = changed == fresh.contacts ? null : fresh.next(changed);
    await book.vault.invite(
      entryId: entry.entryId,
      email: email,
      sealedEntryKey: sealing.entryKey,
      sealedName: sealing.name,
      commitment: opening == null
          ? null
          : await book.keys.shareCommitmentOf(
              opening,
              formerly: found.identity.isFormer,
            ),
      contacts: written == null ? null : await book.sealed(written),
    );
    return written ?? fresh;
  }
}
