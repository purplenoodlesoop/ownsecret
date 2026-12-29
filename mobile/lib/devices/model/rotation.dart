import "package:fast_immutable_collections/fast_immutable_collections.dart";
import "package:fixnum/fixnum.dart";
import "package:ownsecret/cipher/model/bytes.dart";
import "package:ownsecret/cipher/model/cipher.dart";
import "package:ownsecret/cipher/model/keys.dart";
import "package:ownsecret/cipher/model/purpose.dart";
import "package:ownsecret/contacts/model/contacts.dart";
import "package:ownsecret/contacts/model/contacts_sealing.dart";
import "package:ownsecret/contacts/model/vouching.dart";
import "package:ownsecret/entries/model/entry.dart";
import "package:ownsecret/entries/model/opening.dart";
import "package:ownsecret/entries/model/sealing.dart";
import "package:ownsecret/entries/model/vault.dart";
import "package:ownsecret/gen/ownsecret/v1/common.pb.dart" as pb;
import "package:ownsecret/gen/ownsecret/v1/device.pb.dart" as pb;
import "package:ownsecret/gen/ownsecret/v1/entry.pb.dart" as pb;
import "package:ownsecret/gen/ownsecret/v1/share.pb.dart" as pb;
import "package:ownsecret/link/model/link_sealing.dart";
import "package:ownsecret/session/model/account.dart";
import "package:ownsecret/undo/model/versions.dart";

typedef Owned = ({
  pb.Entry sealed,
  VaultEntry? opened,
  pb.ListSharesResponse shares,
});

extension Rotation on Cipher {
  Future<KeyMaterial> mintedFrom(
    AccountSecrets secrets,
    KeyMaterial standing, {
    String? cuttingOff,
  }) => mintMaterial(
    secrets,
    count: standing.count + 1,
    formerSeed: cuttingOff == null ? standing.seed : null,
  );

  Future<IList<pb.Device>> stayingOf(
    Bytes accountSeed,
    Iterable<pb.Device> listed, {
    String? cuttingOff,
  }) async {
    final known = await Future.wait(
      listed.map((one) async => (one, await knows(accountSeed, one))),
    );
    return known
        .where((one) => one.$2 && one.$1.deviceId != cuttingOff)
        .map((one) => one.$1)
        .toIList();
  }

  Future<pb.SealedKeyMaterial> materialFor(
    pb.Device device,
    KeyMaterial material,
  ) async => pb.SealedKeyMaterial(
    deviceId: device.deviceId,
    sealedKeyMaterial: (await sealTo(
      device.carriedKey,
      material.encoded,
      const Purpose.keyMaterial(),
    )).value,
    vouch: (await vouchOf(
      material.seed,
      signingKey: Bytes.of(device.signingKey),
      sealingKey: device.carriedKey,
    )).value,
  );

  Future<pb.CutOffDeviceRequest> cutOffRequest({
    required Vault vault,
    required KeyMaterial standing,
    required AccountSecrets secrets,
    required Account account,
    required ContactsRecord contacts,
    required KeyMaterial minted,
    required Iterable<pb.Device> staying,
    required pb.ListEntriesResponse listed,
    required pb.ListVersionsResponse? kept,
    String? cuttingOff,
  }) async {
    final accountKey = await accountKeyOf(minted);
    final owned = await _inTurn(
      listed.entries.where((entry) => !entry.shared),
      (entry) async => (
        sealed: entry,
        opened: await openedEntry(standing, entry),
        shares: await vault.sharesOf(entry.entryId),
      ),
    );
    final recipients = owned.expand((one) => one.shares.recipients);
    final recognised = await recognising(
      standing.isFormer
          ? contacts.contacts.meeting(await identitiesOf(recipients))
          : contacts.contacts,
      recipients,
    );
    final living = owned.map((one) => one.sealed.entryId).toSet();
    final versions = await versionsResealed(
      standing: standing,
      minted: minted,
      kept: kept?.versions ?? const [],
    );
    return pb.CutOffDeviceRequest(
      deviceId: cuttingOff,
      identity: pb.AccountIdentity(
        signingKey: secrets.identity.signingKey.value,
        sealingKey: secrets.identity.sealingKey.value,
      ),
      standingAccountKey: (await accountKeyOf(standing)).value,
      accountKey: accountKey.value,
      accountKeyProof: (await accountKeyProofOf(secrets, accountKey)).value,
      contacts: await sealedContacts(
        material: minted,
        accountId: account.accountId,
        record: contacts.next(recognised),
      ),
      keyMaterial: await Future.wait(
        staying.map((device) => materialFor(device, minted)),
      ),
      recoverySealedKeyMaterial: (await sealTo(
        secrets.identity.sealingKey,
        minted.encoded,
        const Purpose.keyMaterial(),
      )).value,
      entries: await Future.wait([
        ...owned.map(
          (one) async => (await _resealed(
            standing: standing,
            minted: minted,
            contacts: contacts.contacts,
            ownEmail: account.email.text,
            one: one,
          ))..kept.addAll(versions[one.sealed.entryId] ?? const []),
        ),
        ...versions.entries
            .where((one) => !living.contains(one.key))
            .map(
              (one) async =>
                  pb.ResealedEntry(entryId: one.key, kept: one.value),
            ),
      ]),
      namesKept: kept == null ? null : true,
      links: await linksResealed(
        standing: standing,
        minted: minted,
        links: owned.expand((one) => one.shares.links),
      ),
      held: await Future.wait([
        ...listed.entries
            .where((entry) => entry.shared)
            .map(
              (entry) => _held(
                standing,
                accountKey,
                entry.entryId,
                Bytes.of(entry.sealedEntryKey),
              ),
            ),
        ...listed.invitations.map(
          (waiting) => _held(
            standing,
            accountKey,
            waiting.entryId,
            Bytes.of(waiting.sealedEntryKey),
            sealedName: Bytes.of(waiting.sealedName),
          ),
        ),
      ]),
    );
  }

  static const _callsAtOnce = 8;

  Future<IList<B>> _inTurn<A, B>(
    Iterable<A> all,
    Future<B> Function(A one) each,
  ) async => all.isEmpty
      ? const IListConst([])
      : (await Future.wait(all.take(_callsAtOnce).map(each)))
            .toIList()
            .addAll(await _inTurn(all.skip(_callsAtOnce).toList(), each));

  Future<pb.ResealedEntry> _resealed({
    required KeyMaterial standing,
    required KeyMaterial minted,
    required Contacts contacts,
    required String ownEmail,
    required Owned one,
  }) async {
    final version = one.sealed.version.toInt() + 1;
    final entry = one.opened;
    if (entry == null) {
      return pb.ResealedEntry(
        entryId: one.sealed.entryId,
        version: Int64(version),
      );
    }
    final entryKey = entryKeyAfter(
      entry.entryKey,
      material: minted,
      recipients: one.shares.recipients,
    );
    return pb.ResealedEntry(
      entryId: entry.entryId,
      version: Int64(version),
      sealedContent: (await sealedFor(
        entryKey: entryKey,
        content: entry.content,
        ownerAccountId: entry.ownerAccountId,
        entryId: entry.entryId,
        version: version,
      )).value,
      entryKeys: await vouchedKeysFor(
        contacts: contacts,
        entryId: entry.entryId,
        ownEmail: ownEmail,
        own: minted,
        moving: standing.isFormer,
        recipients: one.shares.recipients,
        entryKey: entryKey,
      ),
      linkKeys: await linkKeysFor(
        standing: standing,
        material: minted,
        entryId: entry.entryId,
        links: one.shares.links,
        entryKey: entryKey,
      ),
    );
  }

  Future<pb.HeldEntry> _held(
    KeyMaterial standing,
    Bytes accountKey,
    String entryId,
    Bytes sealedEntryKey, {
    Bytes? sealedName,
  }) async {
    final entryKey = await openEntryKey(
      standing.seed,
      sealedEntryKey,
      entryId,
      formerly: standing.isFormer,
    );
    final purpose = Purpose.entryName(entryId);
    final name = sealedName == null
        ? null
        : await openFromOthers(standing, sealedName, purpose);
    if (entryKey == null || sealedName != null && name == null) {
      return pb.HeldEntry(entryId: entryId);
    }
    return pb.HeldEntry(
      entryId: entryId,
      sealedEntryKey: (await sealEntryKey(accountKey, entryKey, entryId)).value,
      sealedName: name == null
          ? null
          : (await sealTo(accountKey, name, purpose)).value,
    );
  }
}
