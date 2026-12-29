import "package:fixnum/fixnum.dart";
import "package:grpc/grpc.dart";
import "package:ownsecret/cipher/model/bytes.dart";
import "package:ownsecret/cipher/model/cipher.dart";
import "package:ownsecret/gen/ownsecret/v1/common.pb.dart";

import "held.dart";
import "world.dart";

extension WorldEntries on World {
  List<Entry> listFor(String email) => [
    ...entries.entries
        .where((row) => row.key.$1 == email)
        .map((row) => asOwned(row.key, row.value)),
    ...shares.entries.expand(
      (shared) => shared.value.entries
          .where((share) => share.key == email && share.value.accepted)
          .map((share) => asShared(shared.key, share.value)),
    ),
  ];

  List<Invitation> invitationsFor(String email) => [
    ...shares.entries.expand(
      (shared) => shared.value.entries
          .where((share) => share.key == email && !share.value.accepted)
          .map((share) => asInvitation(shared.key, share.value, email)),
    ),
  ];

  Entry asOwned(Owned held, FakeEntry row) => Entry(
    entryId: held.$2,
    sealedContent: row.sealedContent,
    sealedEntryKey: row.sealedEntryKey,
    listedAtMillis: Int64(row.listedAt),
    updatedAtMillis: Int64(row.updatedAt),
    shared: false,
    version: Int64(row.version),
    ownerAccountId: byEmail(held.$1)?.id ?? "",
  );

  Entry asShared(Owned held, FakeShare share) => Entry(
    entryId: held.$2,
    sealedContent: entries[held]!.sealedContent,
    sealedEntryKey: share.sealedEntryKey,
    listedAtMillis: Int64(share.sharedAt),
    updatedAtMillis: Int64(entries[held]!.updatedAt),
    shared: true,
    version: Int64(entries[held]!.version),
    ownerAccountId: byEmail(held.$1)?.id ?? "",
  );

  Invitation asInvitation(Owned held, FakeShare share, String email) {
    final posing = interloper.value;
    final seen = posing != null && posing.aims(email);
    return Invitation(
      entryId: held.$2,
      fromEmail: held.$1,
      sealedName: share.sealedName,
      sealedEntryKey: share.sealedEntryKey,
      invitedAtMillis: Int64(share.sharedAt),
      fromIdentityKey: seen
          ? posing.ownerKey.value
          : byEmail(held.$1)?.identity.signingKey,
      shareCommitment: seen && share.commitment.isNotEmpty
          ? posing.commitment.value
          : share.commitment,
      shareOpening: seen && share.opening.isNotEmpty
          ? posing.opening.value
          : share.opening,
    );
  }

  Map<String, FakeShare> sharedOf(Owned held) =>
      shares[held] ?? const <String, FakeShare>{};

  List<Recipient> recipientsOf(Owned held) =>
      sharedOf(held).entries
          .map((share) => recipient(share.key, share.value))
          .toList();

  FakeEntry owns(Owned held) =>
      entries[held] ??
      (throw const GrpcError.permissionDenied(
        "That entry is not this account's to write.",
      ));

  void writable(
    Owned held, {
    required Int64 version,
    required List<int> sealedContent,
    required Iterable<SealedEntryKey> keys,
    String? without,
  }) {
    final row = owns(held);
    if (former.value) {
      return;
    }
    final covered = keys.map((key) => World.folded(key.email)).toSet();
    final needed = {held.$1, ...sharedOf(held).keys.where((e) => e != without)};
    if (version.toInt() != row.version + 1 ||
        covered.isNotEmpty && !covered.containsAll(needed) ||
        keys.any((key) => _isAStepBack(held.$1, key))) {
      throw World.overtaken;
    }
  }

  bool _isAStepBack(String owner, SealedEntryKey key) {
    final sealed = Bytes.of(key.sealedEntryKey);
    return (byEmail(key.email)?.hasMoved ?? false) &&
        !(World.folded(key.email) == owner
            ? Cipher.isPresentlyKept(sealed)
            : Cipher.isPresentlySealed(sealed));
  }

  bool written(Owned held, Int64 version, List<int> sealedContent) {
    final row = entries[held];
    return !former.value &&
        row != null &&
        row.version == version.toInt() &&
        Bytes.of(row.sealedContent) == Bytes.of(sealedContent);
  }

  Owned? sharedWith(String email, String entryId) => shares.entries
      .where((shared) => shared.key.$2 == entryId)
      .where((shared) => shared.value.containsKey(email))
      .map((shared) => shared.key)
      .firstOrNull;

  void revise(Owned held, List<int> sealedContent, Int64 version) {
    final row = entries[held];
    if (row != null) {
      entries[held] = row.revised(
        sealedContent: sealedContent,
        version: version.toInt(),
        updatedAt: now,
      );
    }
  }

  void reshare(
    Owned held,
    String email,
    FakeShare Function(FakeShare share) change,
  ) {
    final share = shares[held]?[email];
    if (share != null) {
      shares[held]![email] = change(share);
    }
  }

  void resealKeys(Owned held, Iterable<SealedEntryKey> keys) {
    for (final key in keys) {
      final at = World.folded(key.email);
      final row = entries[held];
      if (at != held.$1) {
        reshare(
          held,
          at,
          (share) => share.resealed(sealedEntryKey: key.sealedEntryKey),
        );
      } else if (row != null) {
        entries[held] = row.rekeyed(key.sealedEntryKey);
      }
    }
  }

  void eraseEntry(Owned held) {
    final holders = sharedOf(held).keys.toList();
    entries.remove(held);
    shares.remove(held);
    forgetLinks(held);
    tellGone(held.$1, held.$2, shared: false);
    for (final email in holders) {
      tellGone(email, held.$2, shared: true);
    }
  }

  void forgetEntries(String email) {
    entries.keys.where((row) => row.$1 == email).toList().forEach(eraseEntry);
    for (final held in shares.keys.toList()) {
      if (shares[held]?.remove(email) != null) {
        tellShares(held);
      }
    }
  }
}
