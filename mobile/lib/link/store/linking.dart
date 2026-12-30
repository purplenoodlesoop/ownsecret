import "dart:math";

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
import "package:ownsecret/entries/store/writes.dart";
import "package:ownsecret/finishing/store/finishing.dart";
import "package:ownsecret/gen/ownsecret/v1/common.pb.dart" as pb;
import "package:ownsecret/link/model/link_address.dart";
import "package:ownsecret/link/model/link_sealing.dart";
import "package:ownsecret/link/model/linking.dart";
import "package:ownsecret/session/model/reach.dart";
import "package:ownsecret/session/model/session.dart";
import "package:ownsecret/session/store/session.dart";
import "package:ownsecret/share/store/shares.dart";

final linkAsked = Event<String>();

final linkRevokeAsked = Event<({String entryId, String linkId})>();

final linkingForgotten = Event<void>();

final linking = Store<Linking>.accum((ctx) {
  ctx.on(linkAsked).drop((entryId) async* {
    yield (_) => const Linking.working();
    final awaited = await ctx.finishingOff(() => ctx._making(entryId));
    yield (_) => awaited;
  });

  ctx.on(linkRevokeAsked).drop((asked) async* {
    yield (_) => const Linking.working();
    final awaited = await ctx.finishingOff(
      () => ctx._revoking(asked.entryId, asked.linkId),
    );
    yield (_) => awaited;
  });

  ctx.on(linkingForgotten).set((_) => const Linking.idle());

  return const Linking.idle();
});

extension LinkAddressing on StateSource {
  Future<LinkAddress?> addressOf(pb.Link link) async {
    final held = read(session);
    if (held is! SessionSignedIn) {
      return null;
    }
    final secret = await read(cipher).linkSecretOf(held.material, link);
    return secret == null
        ? null
        : LinkAddress.on(
            held.account.linksOpenAt,
            linkId: link.linkId,
            secret: secret,
          );
  }
}

extension on StoreAcc<Linking> {
  static const notOurs = "That entry is not this account's to link to.";

  Future<Linking> _making(String entryId) async {
    final talking = read(vault);
    final held = read(session);
    final known = read(entries).entry(entryId, shared: false);
    if (talking == null || held is! SessionSignedIn || known == null) {
      return const Linking.failed(notOurs);
    }
    final keys = read(cipher);
    try {
      final entry = await standingAfresh(entryId);
      final minted = await keys.mintedLink(
        linkId: LinkAddress.mintId(Random.secure()),
        entryId: entryId,
        material: held.material,
        entryKey: entry.entryKey,
      );
      await talking.makeLink(
        linkId: minted.linkId,
        entryId: entryId,
        sealedEntryKey: minted.sealedEntryKey,
        sealedSecret: minted.sealedSecret,
      );
      reachObserved(this, const Reach.reachable());
      if (read(entries).entry(entryId, shared: false)?.entryKey !=
          entry.entryKey) {
        entryResealAsked(this, entryId);
      }
      recipientsAsked(this, entryId);
      return Linking.made(
        LinkAddress.on(
          held.account.linksOpenAt,
          linkId: minted.linkId,
          secret: minted.secret,
        ),
      );
    } on UnsealableKey catch (_) {
      return const Linking.failed(UnsealableKey.reason);
    } on VaultFailure catch (failure) {
      return _failing(failure);
    } on Object catch (error) {
      return Linking.failed(CallFailure.unforeseen(error));
    }
  }

  Future<Linking> _revoking(String entryId, String linkId) async {
    final talking = read(vault);
    final held = read(session);
    final entry = read(entries).entry(entryId, shared: false);
    if (talking == null || held is! SessionSignedIn || entry == null) {
      return const Linking.failed(notOurs);
    }
    try {
      await rewriting(
        entry,
        (standing) => _revoked(talking, held, standing, linkId),
      );
      reachObserved(this, const Reach.reachable());
      recipientsAsked(this, entryId);
      return const Linking.idle();
    } on UnsealableKey catch (_) {
      return const Linking.failed(UnsealableKey.reason);
    } on NotMoved catch (_) {
      return const Linking.failed(NotMoved.reason);
    } on ShareRefusal catch (refusal) {
      return Linking.failed(refusal.reason);
    } on VaultFailure catch (failure) {
      return _failing(failure);
    } on Object catch (error) {
      return Linking.failed(CallFailure.unforeseen(error));
    }
  }

  Future<void> _revoked(
    Vault talking,
    SessionSignedIn held,
    VaultEntry entry,
    String linkId,
  ) async {
    final keys = read(cipher);
    final version = entry.version + 1;
    final shares = await talking.sharesOf(entry.entryId);
    final entryKey = keys.entryKeyAfter(
      entry.entryKey,
      material: held.material,
      recipients: shares.recipients,
    );
    final known = await ContactsBook(
      vault: talking,
      keys: keys,
      material: held.material,
      accountId: held.account.accountId,
    ).fetch();
    final staying = shares.links.where((link) => link.linkId != linkId);
    await talking.revokeLink(
      entryId: entry.entryId,
      linkId: linkId,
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
        recipients: shares.recipients,
        entryKey: entryKey,
      ),
      linkKeys: await keys.linkKeysFor(
        standing: held.material,
        material: held.material,
        entryId: entry.entryId,
        links: staying,
        entryKey: entryKey,
      ),
    );
    holdersSeen(this, (
      entryId: entry.entryId,
      holding: Holding.of(
        entryKey,
        recipients: shares.recipients,
        links: staying,
      ),
    ));
  }

  Linking _failing(VaultFailure failure) {
    if (failure.problem == VaultProblem.unreachable) {
      reachObserved(this, Reach.unreachable(failure.reason));
    }
    return Linking.failed(failure.reason);
  }
}
