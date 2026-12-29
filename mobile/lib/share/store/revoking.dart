import "package:caffeine/caffeine.dart";
import "package:ownsecret/cipher/model/cipher.dart";
import "package:ownsecret/cipher/store/cipher.dart";
import "package:ownsecret/client/model/call_failure.dart";
import "package:ownsecret/client/store/connection.dart";
import "package:ownsecret/contacts/model/contacts_book.dart";
import "package:ownsecret/contacts/model/refusal.dart";
import "package:ownsecret/contacts/model/vouching.dart";
import "package:ownsecret/entries/model/entry.dart";
import "package:ownsecret/entries/model/holding.dart";
import "package:ownsecret/entries/model/sealing.dart";
import "package:ownsecret/entries/model/vault.dart";
import "package:ownsecret/entries/store/entries.dart";
import "package:ownsecret/entries/store/holders.dart";
import "package:ownsecret/entries/store/rewriting.dart";
import "package:ownsecret/link/model/link_sealing.dart";
import "package:ownsecret/session/model/session.dart";
import "package:ownsecret/session/store/session.dart";
import "package:ownsecret/share/model/share.dart";
import "package:ownsecret/share/store/inviting.dart";
import "package:ownsecret/share/store/shares.dart";

extension Revoking on StoreAcc<Invite> {
  Future<Invite> revoking(String entryId, String email) async {
    final talking = read(vault);
    final held = read(session);
    final entry = read(entries).entry(entryId, shared: false);
    if (talking == null || held is! SessionSignedIn || entry == null) {
      return const Invite.failed("That entry is not this account's to share.");
    }
    try {
      await rewriting(
        entry,
        (standing) => _revoked(talking, held, standing, email),
      );
      recipientsAsked(this, entryId);
      return const Invite.idle();
    } on UnsealableKey catch (_) {
      return const Invite.failed(UnsealableKey.reason);
    } on NotMoved catch (_) {
      return const Invite.failed(NotMoved.reason);
    } on ShareRefusal catch (refusal) {
      return Invite.failed(refusal.reason);
    } on VaultFailure catch (failure) {
      observing(failure);
      return Invite.failed(failure.reason);
    } on Object catch (error) {
      return Invite.failed(CallFailure.unforeseen(error));
    }
  }

  Future<void> _revoked(
    Vault talking,
    SessionSignedIn held,
    VaultEntry entry,
    String email,
  ) async {
    final keys = read(cipher);
    final version = entry.version + 1;
    final shares = await talking.sharesOf(entry.entryId);
    final staying = shares.recipients.where(
      (recipient) => recipient.email.toLowerCase() != email.toLowerCase(),
    );
    final entryKey = keys.entryKeyAfter(
      entry.entryKey,
      material: held.material,
      recipients: staying,
    );
    final known = await ContactsBook(
      vault: talking,
      keys: keys,
      material: held.material,
      accountId: held.account.accountId,
    ).fetch();
    await talking.revoke(
      entryId: entry.entryId,
      email: email,
      version: version,
      sealedContent: await keys.sealedFor(
        entryKey: entryKey,
        content: entry.content,
        ownerAccountId: entry.ownerAccountId,
        entryId: entry.entryId,
        version: version,
      ),
      entryKeys: await keys.vouchedKeysFor(
        contacts: known.contacts,
        entryId: entry.entryId,
        ownEmail: held.account.email.text,
        own: held.material,
        recipients: staying,
        entryKey: entryKey,
      ),
      linkKeys: await keys.linkKeysFor(
        standing: held.material,
        material: held.material,
        entryId: entry.entryId,
        links: shares.links,
        entryKey: entryKey,
      ),
    );
    holdersSeen(this, (
      entryId: entry.entryId,
      holding: Holding.of(entryKey, recipients: staying, links: shares.links),
    ));
  }
}
