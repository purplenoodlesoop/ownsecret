import "dart:convert";

import "package:fast_immutable_collections/fast_immutable_collections.dart";
import "package:ownsecret/cipher/model/bytes.dart";
import "package:ownsecret/cipher/model/cipher.dart";
import "package:ownsecret/cipher/model/entry_content.dart";
import "package:ownsecret/cipher/model/keys.dart";
import "package:ownsecret/cipher/model/purpose.dart";
import "package:ownsecret/entries/model/entry.dart";
import "package:ownsecret/gen/ownsecret/v1/common.pb.dart" as pb;

extension Behind on KeyMaterial {
  bool isBehind(Iterable<pb.Entry> listed) =>
      isFormer &&
      listed.any(
        (entry) =>
            !entry.shared &&
            Cipher.isPresentlyKept(Bytes.of(entry.sealedEntryKey)),
      );
}

extension EntryOpening on Cipher {
  Future<VaultEntry?> openedEntry(KeyMaterial material, pb.Entry sealed) async {
    final sealedEntryKey = Bytes.of(sealed.sealedEntryKey);
    final entryKey = sealed.shared
        ? await openEntryKey(
            material.seed,
            sealedEntryKey,
            sealed.entryId,
            formerly: material.isFormer,
          )
        : await openOwnEntryKey(material, sealedEntryKey, sealed.entryId);
    if (entryKey == null) {
      return null;
    }
    final content = await contentOf(entryKey, sealed);
    return content == null
        ? null
        : VaultEntry(
            entryId: sealed.entryId,
            content: content,
            sealedContent: Bytes.of(sealed.sealedContent),
            sealedEntryKey: sealedEntryKey,
            entryKey: entryKey,
            keyCount: material.count,
            listedAtMillis: sealed.listedAtMillis.toInt(),
            updatedAtMillis: sealed.updatedAtMillis.toInt(),
            shared: sealed.shared,
            version: sealed.version.toInt(),
            ownerAccountId: sealed.ownerAccountId,
          );
  }

  Future<VaultInvitation?> openedInvitation(
    KeyMaterial material,
    pb.Invitation waiting,
  ) async {
    final name = await openFromOthers(
      material,
      Bytes.of(waiting.sealedName),
      Purpose.entryName(waiting.entryId),
    );
    if (name == null) {
      return null;
    }
    try {
      return VaultInvitation(
        entryId: waiting.entryId,
        fromEmail: waiting.fromEmail,
        name: utf8.decode(name.value),
        invitedAtMillis: waiting.invitedAtMillis.toInt(),
        sealedName: Bytes.of(waiting.sealedName),
        sealedEntryKey: Bytes.of(waiting.sealedEntryKey),
        fromIdentityKey: Bytes.of(waiting.fromIdentityKey),
        commitment: Bytes.of(waiting.shareCommitment),
        opening: Bytes.of(waiting.shareOpening),
      );
    } on FormatException catch (_) {
      return null;
    }
  }

  Future<Entries> openedList(
    KeyMaterial material, {
    required Iterable<pb.Entry> sealed,
    required Iterable<pb.Invitation> waiting,
  }) async {
    final opened = await Future.wait(
      sealed.map(
        (entry) async =>
            (entry: entry, held: await openedEntry(material, entry)),
      ),
    );
    return Entries.read(
      entries: Entries.inListOrder(opened.map((one) => one.held).nonNulls),
      unopened: opened
          .where((one) => one.held == null)
          .map((one) => one.entry)
          .toIList(),
      invitations: Entries.inArrivalOrder(
        (await Future.wait(
          waiting.map((one) => openedInvitation(material, one)),
        )).nonNulls,
      ),
    );
  }

  Future<EntryContent?> contentOf(EntryKey entryKey, pb.Entry sealed) async {
    final sealedContent = Bytes.of(sealed.sealedContent);
    final content = await openEntry(
      entryKey.key,
      sealedContent,
      boundTo: entrySealBinding(
        accountId: sealed.ownerAccountId,
        entryId: sealed.entryId,
        version: sealed.version.toInt(),
        formerly: entryKey.isFormer,
      ),
    );
    return content != null ||
            !entryKey.isFormer ||
            sealed.version.toInt() != VaultEntry.versionSealedBefore
        ? content
        : openEntry(entryKey.key, sealedContent);
  }
}
