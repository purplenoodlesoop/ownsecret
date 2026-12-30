import "package:caffeine/caffeine.dart";
import "package:fast_immutable_collections/fast_immutable_collections.dart";
import "package:ownsecret/cipher/model/bytes.dart";
import "package:ownsecret/cipher/model/cipher.dart";
import "package:ownsecret/cipher/model/entry_content.dart";
import "package:ownsecret/cipher/model/keys.dart";
import "package:ownsecret/cipher/store/cipher.dart";
import "package:ownsecret/client/model/call_failure.dart";
import "package:ownsecret/client/store/connection.dart";
import "package:ownsecret/contacts/model/contacts.dart";
import "package:ownsecret/contacts/model/contacts_book.dart";
import "package:ownsecret/contacts/model/refusal.dart";
import "package:ownsecret/contacts/model/vouching.dart";
import "package:ownsecret/contacts/store/contacts.dart";
import "package:ownsecret/entries/model/entry.dart";
import "package:ownsecret/entries/model/holding.dart";
import "package:ownsecret/entries/model/sealing.dart";
import "package:ownsecret/entries/model/vault.dart";
import "package:ownsecret/entries/model/write.dart";
import "package:ownsecret/entries/store/entries.dart";
import "package:ownsecret/entries/store/holders.dart";
import "package:ownsecret/entries/store/rewriting.dart";
import "package:ownsecret/gen/ownsecret/v1/common.pb.dart" as pb;
import "package:ownsecret/gen/ownsecret/v1/share.pb.dart" as pb;
import "package:ownsecret/gen/ownsecret/v1/sync.pb.dart" as pb;
import "package:ownsecret/link/model/link_sealing.dart";
import "package:ownsecret/session/model/reach.dart";
import "package:ownsecret/session/model/session.dart";
import "package:ownsecret/session/store/session.dart";

typedef ResealedKeys = ({
  IList<pb.SealedEntryKey> entryKeys,
  IList<pb.SealedLinkKey> linkKeys,
});

extension Resealing on StoreAcc<Write> {
  Stream<Edit<Write>> resealing(pb.SharesWritten seen) async* {
    final standing = read(entries).entry(seen.entryId, shared: false);
    if (standing == null) {
      return;
    }
    final now = Holding.of(
      standing.entryKey,
      recipients: seen.recipients,
      links: seen.links,
    );
    if (now.outlives(read(holders)[seen.entryId]) &&
        !_isDue(standing, seen.recipients)) {
      holdersSeen(this, (entryId: seen.entryId, holding: now));
      return;
    }
    yield* _again(standing);
  }

  bool _isDue(VaultEntry standing, Iterable<pb.Recipient> recipients) =>
      standing.entryKey.isFormer &&
      read(session).held?.isFormer == false &&
      recipients.every((one) => !Bytes.of(one.accountKey).isFormerKey);

  Stream<Edit<Write>> renewingKeys() async* {
    final due = read(entries).owned
        .where((entry) => _isDue(entry, const []))
        .map((entry) => entry.entryId);
    for (final entryId in due) {
      final recipients = await _recipientsOf(entryId);
      final standing = read(entries).entry(entryId, shared: false);
      if (standing != null &&
          recipients != null &&
          _isDue(standing, recipients)) {
        yield* _again(standing);
      }
    }
  }

  Future<Iterable<pb.Recipient>?> _recipientsOf(String entryId) async {
    try {
      return (await read(vault)?.sharesOf(entryId))?.recipients;
    } on VaultFailure catch (_) {
      return null;
    }
  }

  Stream<Edit<Write>> resealingAfresh(String entryId) async* {
    final standing = read(entries).entry(entryId, shared: false);
    if (standing != null) {
      yield* _again(standing);
    }
  }

  Stream<Edit<Write>> _again(VaultEntry standing) async* {
    final talking = read(vault);
    final held = read(session);
    if (talking == null || held is! SessionSignedIn) {
      return;
    }
    try {
      final written = await rewriting(
        standing,
        (now) async => now.entryKey == standing.entryKey
            ? await resealed(talking, held, now, now.content, minting: true)
            : now.sealed,
      );
      entryListed(this, written);
    } on UnsealableKey catch (_) {
      yield (_) => const Write.failed(UnsealableKey.reason);
    } on NotMoved catch (_) {
      yield (_) => const Write.failed(NotMoved.reason);
    } on ShareRefusal catch (refusal) {
      yield (_) => Write.failed(refusal.reason);
    } on VaultFailure catch (failure) {
      if (failure.problem == VaultProblem.gone ||
          failure.problem == VaultProblem.sealed) {
        return;
      }
      if (failure.problem == VaultProblem.unreachable) {
        reachObserved(this, Reach.unreachable(failure.reason));
      }
      yield (_) => Write.failed(failure.reason);
    } on Object catch (error) {
      yield (_) => Write.failed(CallFailure.unforeseen(error));
    }
  }

  Future<pb.Entry> resealed(
    Vault talking,
    SessionSignedIn held,
    VaultEntry standing,
    EntryContent content, {
    bool minting = false,
    Future<Object?>? alongside,
  }) async {
    final asked = talking.sharesOf(standing.entryId);
    await Future.wait([asked, ?alongside]);
    final shares = await asked;
    final keys = read(cipher);
    final version = standing.version + 1;
    final kept = Holding.of(
      standing.entryKey,
      recipients: shares.recipients,
      links: shares.links,
    );
    final entryKey =
        minting ||
            !kept.outlives(read(holders)[standing.entryId]) ||
            _isDue(standing, shares.recipients)
        ? keys.entryKeyAfter(
            standing.entryKey,
            material: held.material,
            recipients: shares.recipients,
          )
        : standing.entryKey;
    final sealed = minting
        ? await _keysFor(talking, held, shares, standing, entryKey)
        : await _keysIfVouched(talking, held, shares, standing, entryKey);
    final written = await talking.write(
      entryId: standing.entryId,
      sealedContent: await keys.sealedFor(
        entryKey: sealed == null ? standing.entryKey : entryKey,
        content: content,
        ownerAccountId: standing.ownerAccountId,
        entryId: standing.entryId,
        version: version,
      ),
      version: version,
      entryKeys: sealed?.entryKeys ?? const IListConst([]),
      linkKeys: sealed?.linkKeys ?? const IListConst([]),
    );
    if (sealed != null) {
      holdersSeen(this, (
        entryId: standing.entryId,
        holding: kept.copyWith(entryKey: entryKey),
      ));
    }
    return written;
  }

  Future<ResealedKeys?> _keysIfVouched(
    Vault talking,
    SessionSignedIn held,
    pb.ListSharesResponse shares,
    VaultEntry standing,
    EntryKey entryKey,
  ) async {
    try {
      return await _keysFor(talking, held, shares, standing, entryKey);
    } on ShareRefusal catch (_) {
      return null;
    } on UnsealableKey catch (_) {
      return null;
    } on NotMoved catch (_) {
      return null;
    }
  }

  Future<ResealedKeys> _keysFor(
    Vault talking,
    SessionSignedIn held,
    pb.ListSharesResponse shares,
    VaultEntry standing,
    EntryKey entryKey,
  ) async {
    final keys = read(cipher);
    final book = ContactsBook(
      vault: talking,
      keys: keys,
      material: held.material,
      accountId: held.account.accountId,
    );
    final contacts = shares.recipients.isEmpty
        ? Contacts.empty
        : (await book.fetch()).contacts;
    final entryKeys = await keys.vouchedKeysFor(
      contacts: contacts,
      entryId: standing.entryId,
      ownEmail: held.account.email.text,
      own: held.material,
      recipients: shares.recipients,
      entryKey: entryKey,
    );
    if (await keys.recognising(contacts, shares.recipients) != contacts) {
      final moved = await keys.identitiesOf(shares.recipients);
      contactsSeen(
        this,
        await book.change((fresh) => fresh.recognisingAll(moved)),
      );
    }
    return (
      entryKeys: entryKeys,
      linkKeys: await keys.linkKeysFor(
        standing: held.material,
        material: held.material,
        entryId: standing.entryId,
        links: shares.links,
        entryKey: entryKey,
      ),
    );
  }
}
