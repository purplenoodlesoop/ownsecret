import "dart:math";

import "package:fast_immutable_collections/fast_immutable_collections.dart";
import "package:fixnum/fixnum.dart";
import "package:freezed_annotation/freezed_annotation.dart";
import "package:ownsecret/cipher/model/bytes.dart";
import "package:ownsecret/cipher/model/entry_content.dart";
import "package:ownsecret/cipher/model/keys.dart";
import "package:ownsecret/gen/ownsecret/v1/common.pb.dart" as pb;

part "entry.freezed.dart";

@freezed
abstract class VaultEntry with _$VaultEntry {
  const factory VaultEntry({
    required String entryId,
    required EntryContent content,
    required Bytes sealedContent,
    required Bytes sealedEntryKey,
    required EntryKey entryKey,
    required int keyCount,
    required int listedAtMillis,
    required int updatedAtMillis,
    required bool shared,
    required int version,
    required String ownerAccountId,
  }) = _VaultEntry;

  const VaultEntry._();

  static const idLength = 16;

  static const unnamed = "Unnamed";

  static const firstVersion = 1;

  static const versionSealedBefore = 1;

  static String titleOf(String name) => name.trim().isEmpty ? unnamed : name;

  static String mintId(Random random) => Iterable<String>.generate(
    idLength,
    (_) => random.nextInt(256).toRadixString(16).padLeft(2, "0"),
  ).join();

  bool get owned => !shared;

  String get title => titleOf(content.name);

  int get fieldCount => content.fields.length;

  pb.Entry get sealed => pb.Entry(
    entryId: entryId,
    sealedContent: sealedContent.value,
    sealedEntryKey: sealedEntryKey.value,
    listedAtMillis: Int64(listedAtMillis),
    updatedAtMillis: Int64(updatedAtMillis),
    shared: shared,
    version: Int64(version),
    ownerAccountId: ownerAccountId,
  );

  bool answers(String query) {
    final needle = query.needle;
    return needle.isEmpty ||
        content.name.holds(needle) ||
        content.fields.any((field) => field.key.holds(needle));
  }

  int byListing(VaultEntry other) {
    final listed = listedAtMillis.compareTo(other.listedAtMillis);
    if (listed != 0) {
      return listed;
    }
    final identity = entryId.compareTo(other.entryId);
    return identity != 0
        ? identity
        : (shared ? 1 : 0).compareTo(other.shared ? 1 : 0);
  }
}

@freezed
abstract class VaultInvitation with _$VaultInvitation {
  const factory VaultInvitation({
    required String entryId,
    required String fromEmail,
    required String name,
    required int invitedAtMillis,
    required Bytes sealedName,
    required Bytes sealedEntryKey,
    required Bytes fromIdentityKey,
    required Bytes commitment,
    required Bytes opening,
  }) = _VaultInvitation;

  const VaultInvitation._();

  String get title => VaultEntry.titleOf(name);

  pb.Invitation get sealed => pb.Invitation(
    entryId: entryId,
    fromEmail: fromEmail,
    sealedName: sealedName.value,
    sealedEntryKey: sealedEntryKey.value,
    invitedAtMillis: Int64(invitedAtMillis),
    fromIdentityKey: fromIdentityKey.value,
    shareCommitment: commitment.value,
    shareOpening: opening.value,
  );

  bool answers(String query) {
    final needle = query.needle;
    return needle.isEmpty || name.holds(needle);
  }

  int byArrival(VaultInvitation other) =>
      invitedAtMillis.compareTo(other.invitedAtMillis) != 0
      ? invitedAtMillis.compareTo(other.invitedAtMillis)
      : entryId.compareTo(other.entryId);
}

@freezed
sealed class Entries with _$Entries {
  const factory Entries.reading() = EntriesReading;

  const factory Entries.read({
    required IList<VaultEntry> entries,
    @Default(IListConst<VaultInvitation>([]))
    IList<VaultInvitation> invitations,
    @Default(IListConst<pb.Entry>([])) IList<pb.Entry> unopened,
  }) = EntriesRead;

  const factory Entries.unread(String reason) = EntriesUnread;

  const Entries._();

  static IList<VaultEntry> inListOrder(Iterable<VaultEntry> all) =>
      all.toIList().sort((left, right) => left.byListing(right));

  static IList<VaultEntry> inNameOrder(Iterable<VaultEntry> all) => all
      .toIList()
      .indexed
      .toIList()
      .sort((left, right) {
        final byName = left.$2.title.toLowerCase().compareTo(
          right.$2.title.toLowerCase(),
        );
        return byName != 0 ? byName : left.$1.compareTo(right.$1);
      })
      .map((ranked) => ranked.$2)
      .toIList();

  static IList<VaultInvitation> inArrivalOrder(Iterable<VaultInvitation> all) =>
      all.toIList().sort((left, right) => left.byArrival(right));

  IList<VaultEntry> get held => switch (this) {
    EntriesRead(:final entries) => entries,
    EntriesReading() || EntriesUnread() => const IListConst<VaultEntry>([]),
  };

  IList<VaultInvitation> get waiting => switch (this) {
    EntriesRead(:final invitations) => invitations,
    EntriesReading() ||
    EntriesUnread() => const IListConst<VaultInvitation>([]),
  };

  IList<pb.Entry> get shut => switch (this) {
    EntriesRead(:final unopened) => unopened,
    EntriesReading() || EntriesUnread() => const IListConst<pb.Entry>([]),
  };

  IList<VaultEntry> get owned => held.where((entry) => entry.owned).toIList();

  VaultEntry? entry(String entryId, {required bool shared}) => held
      .where((entry) => entry.entryId == entryId && entry.shared == shared)
      .firstOrNull;

  Entries since(Entries before, Entries now) {
    if (this is! EntriesRead || before is EntriesRead && now is! EntriesRead) {
      return this is EntriesRead ? now : this;
    }
    final known = before._versions;
    final present = now._versions;
    final listed = _versions;
    bool isNewer((String, bool) one, int version) =>
        listed[one] == null ? !known.containsKey(one) : version > listed[one]!;
    bool stands((String, bool) one) =>
        present.containsKey(one) || !known.containsKey(one);
    final newer = now.held
        .where((entry) => isNewer(entry._place, entry.version))
        .toIList();
    final newerShut = now.shut
        .where((entry) => isNewer(entry._place, entry.version.toInt()))
        .toIList();
    final replaced = {
      ...newer.map((entry) => entry._place),
      ...newerShut.map((entry) => entry._place),
    };
    final asked = before.waiting.map((one) => one.entryId).toISet();
    final asking = now.waiting.map((one) => one.entryId).toISet();
    final told = waiting.map((one) => one.entryId).toISet();
    return Entries.read(
      entries: inListOrder([
        ...held.where(
          (entry) => stands(entry._place) && !replaced.contains(entry._place),
        ),
        ...newer,
      ]),
      invitations: inArrivalOrder([
        ...waiting.where(
          (one) => asking.contains(one.entryId) || !asked.contains(one.entryId),
        ),
        ...now.waiting.where(
          (one) => !asked.contains(one.entryId) && !told.contains(one.entryId),
        ),
      ]),
      unopened: [
        ...shut.where(
          (entry) => stands(entry._place) && !replaced.contains(entry._place),
        ),
        ...newerShut,
      ].toIList(),
    );
  }

  Map<(String, bool), int> get _versions => {
    for (final entry in held) entry._place: entry.version,
    for (final entry in shut) entry._place: entry.version.toInt(),
  };

  IList<ListRow> rowsFor(String query) => switch (this) {
    EntriesRead(:final entries, :final invitations, :final unopened) => IList([
      ...invitations
          .where((invitation) => invitation.answers(query))
          .map(ListRow.invited),
      ...inNameOrder(entries.where((entry) => entry.answers(query)))
          .map(ListRow.listed),
      if (query.needle.isEmpty) ...unopened.map(ListRow.unopened),
    ]),
    EntriesReading() || EntriesUnread() => const IListConst<ListRow>([]),
  };
}

@freezed
sealed class ListRow with _$ListRow {
  const factory ListRow.invited(VaultInvitation invitation) = InvitedRow;

  const factory ListRow.listed(VaultEntry entry) = ListedRow;

  const factory ListRow.unopened(pb.Entry sealed) = UnopenedRow;
}

extension on VaultEntry {
  (String, bool) get _place => (entryId, shared);
}

extension on pb.Entry {
  (String, bool) get _place => (entryId, shared);
}

extension Counting on int {
  String counted(String one, String more) => "$this ${this == 1 ? one : more}";
}

extension on String {
  String get needle => trim().toLowerCase();

  bool holds(String needle) => toLowerCase().contains(needle);
}
