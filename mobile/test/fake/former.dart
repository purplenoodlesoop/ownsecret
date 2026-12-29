import "dart:convert";
import "dart:math";

import "package:grpc/grpc_connection_interface.dart";
import "package:ownsecret/address/model/email_address.dart";
import "package:ownsecret/cipher/model/bytes.dart";
import "package:ownsecret/cipher/model/cipher.dart";
import "package:ownsecret/cipher/model/entry_content.dart";
import "package:ownsecret/cipher/model/keys.dart";
import "package:ownsecret/contacts/model/contacts.dart";
import "package:ownsecret/contacts/model/contacts_sealing.dart";
import "package:ownsecret/entries/store/entry_cache.dart";
import "package:ownsecret/entries/store/entry_place_device.dart";
import "package:ownsecret/fill/model/filler.dart";
import "package:ownsecret/gen/ownsecret/v1/common.pb.dart" as pb;
import "package:ownsecret/link/model/link_address.dart";
import "package:ownsecret/phrase/model/recovery_phrase.dart";
import "package:ownsecret/session/model/account.dart";
import "package:ownsecret/session/model/device_store.dart";
import "package:ownsecret/session/model/session.dart";

import "device_store.dart";
import "harness.dart";
import "held.dart";

final class FormerDevice {
  const FormerDevice({
    required this.harness,
    required this.session,
    required this.store,
    required this.cache,
  });

  final Harness harness;

  final SessionSignedIn session;

  final DeviceStore store;

  final EntryCache cache;

  Device started({
    ClientChannelBase? over,
    bool reachable = true,
    Filler filler = const NoFiller(),
  }) => harness.device(
    store: store,
    cache: cache,
    over: over,
    reachable: reachable,
    filler: filler,
  );
}

final class FormerAccount {
  const FormerAccount({
    required this.harness,
    required this.email,
    required this.phrase,
    required this.secrets,
    required this.material,
  });

  static const _keys = Harness.cipher;

  static Future<FormerAccount> made(
    Harness harness,
    String email, {
    required int seed,
  }) async {
    final phrase = RecoveryPhrase.mint(Random(seed));
    final secrets = await _keys.accountSecretsOf(phrase);
    final unsigned = KeyMaterial(
      seed: _keys.mintKey(),
      recovery: secrets.former.identity,
      count: KeyMaterial.firstCount,
      proof: Bytes.of(const []),
    );
    final material = unsigned.copyWith(
      proof: await _keys.signWith(
        secrets.signing.classical,
        _keys.keyMaterialMessage(unsigned),
      ),
    );
    final accountKey = await _keys.accountKeyOf(material);
    final identity = secrets.former.identity;
    harness.world
      ..accounts[email] = FakeAccount(
        id: harness.world.mint("account"),
        email: email,
        identity: pb.AccountIdentity(
          signingKey: identity.signingKey.value,
          sealingKey: identity.sealingKey.value,
        ),
        recoverySealed: (await _keys.sealFormerly(
          identity.sealingKey,
          material.encoded,
        )).value,
        accountKey: accountKey.value,
      )
      ..proofs[email] = (await _keys.signWith(
        secrets.signing.classical,
        _keys.accountKeyProofMessage(
          identityKey: identity.signingKey,
          accountKey: accountKey,
        ),
      )).value;
    return FormerAccount(
      harness: harness,
      email: email,
      phrase: phrase,
      secrets: secrets,
      material: material,
    );
  }

  final Harness harness;

  final String email;

  final RecoveryPhrase phrase;

  final AccountSecrets secrets;

  final KeyMaterial material;

  World get world => harness.world;

  FakeAccount get held => world.byEmail(email)!;

  Future<FormerDevice> deviceNamed(String name) async {
    final secrets = await _keys.deviceSecretsOf(
      signingSeed: _keys.mintKey(),
      formerSealingSeed: _keys.mintKey(),
    );
    final publicKey = await _keys.formerKeyOf(secrets.formerSealingSeed!);
    final device = world.joined(
      held,
      pb.NewDevice(
        name: name,
        publicKey: publicKey.value,
        signingKey: secrets.signingKey.value,
      ),
      sealedKeyMaterial: (await _keys.sealFormerly(
        publicKey,
        material.encoded,
      )).value,
    );
    final session = SessionSignedIn(
      account: Account(
        server: Harness.server,
        email: EmailAddress(text: email),
        accountId: held.id,
        deviceId: device.id,
      ),
      device: secrets,
      material: material,
    );
    final store = MemoryDeviceStore();
    await store.keep(session);
    return FormerDevice(
      harness: harness,
      session: session,
      store: store,
      cache: KeptEntryCache(const EntryPlace().inMemory()),
    );
  }

  Future<EntryKey> keeps(String entryId, EntryContent content) async {
    final entryKey = _keys.mintEntryKey(material);
    final at = world.now;
    world.entries[(email, entryId)] = FakeEntry(
      sealedEntryKey: (await _keys.keepEntryKey(
        material,
        entryKey,
        entryId,
      )).value,
      sealedContent: (await _keys.sealEntry(
        entryKey.key,
        content,
        boundTo: _keys.entrySealBinding(
          accountId: held.id,
          entryId: entryId,
          version: 1,
          formerly: true,
        ),
      )).value,
      listedAt: at,
      updatedAt: at,
      version: 1,
    );
    return entryKey;
  }

  Future<void> shares(
    String entryId,
    EntryKey entryKey,
    FormerAccount other, {
    String name = "",
    bool accepted = true,
  }) async {
    final theirs = Bytes.of(other.held.accountKey);
    world.shares.putIfAbsent((
      email,
      entryId,
    ), () => {})[other.email] = FakeShare(
      sealedEntryKey: (await _keys.sealFormerly(theirs, entryKey.key)).value,
      sealedName: (await _keys.sealFormerly(
        theirs,
        Bytes.of(utf8.encode(name)),
      )).value,
      sharedAt: world.now,
      accepted: accepted,
    );
  }

  Future<LinkAddress> links(String entryId, EntryKey entryKey) async {
    final linkId = LinkAddress.mintId(Random(entryId.hashCode));
    final minted = await _linked(linkId, entryId, entryKey);
    world.links[linkId] = FakeLink(
      owned: (email, entryId),
      sealedEntryKey: minted.key.value,
      sealedSecret: minted.secret.value,
      madeAt: world.now,
    );
    return LinkAddress.on(Harness.server, linkId: linkId, secret: minted.plain);
  }

  Future<({Bytes plain, Bytes key, Bytes secret})> _linked(
    String linkId,
    String entryId,
    EntryKey entryKey,
  ) async {
    final plain = _keys.mintKey();
    return (
      plain: plain,
      key: await _keys.sealFormerly(
        await _keys.formerKeyOf(plain),
        entryKey.key,
      ),
      secret: await _keys.sealFormerly(
        await _keys.accountKeyOf(material),
        plain,
      ),
    );
  }

  Future<void> knows(Iterable<FormerAccount> others) async {
    final contacts = await others.fold<Future<Contacts>>(
      Future.value(Contacts.empty),
      (before, one) async => (await before)
          .invitedTo(one.email)
          .knowing(
            one.email,
            await _keys.identified(one.secrets.former.identity.signingKey),
          ),
    );
    world.contacts[email] = await _keys.sealedContacts(
      material: material,
      accountId: held.id,
      record: ContactsRecord(contacts: contacts, version: 1),
    );
  }

  Iterable<Bytes> get everythingSealedForIt => [
    held.recoverySealed,
    ...held.devices.values
        .map((one) => one.sealedKeyMaterial)
        .where((one) => one.isNotEmpty),
    ...world.entries.entries
        .where((one) => one.key.$1 == email)
        .map((one) => one.value.sealedEntryKey),
    ...world.shares.values
        .map((one) => one[email])
        .nonNulls
        .expand((one) => [one.sealedEntryKey, one.sealedName])
        .where((one) => one.isNotEmpty),
    ...world.links.values
        .where((one) => one.owned.$1 == email)
        .expand((one) => [one.sealedEntryKey, one.sealedSecret]),
  ].map(Bytes.of);
}
