import "package:fast_immutable_collections/fast_immutable_collections.dart";
import "package:freezed_annotation/freezed_annotation.dart";
import "package:ownsecret/cipher/model/keys.dart";
import "package:ownsecret/gen/ownsecret/v1/common.pb.dart" as pb;

part "holding.freezed.dart";

@freezed
abstract class Holding with _$Holding {
  const factory Holding({
    required EntryKey entryKey,
    required ISet<String> holders,
  }) = _Holding;

  const Holding._();

  factory Holding.of(
    EntryKey entryKey, {
    required Iterable<pb.Recipient> recipients,
    required Iterable<pb.Link> links,
  }) => Holding(
    entryKey: entryKey,
    holders: {
      ...recipients.map((one) => one.email.toLowerCase()),
      ...links.map((one) => "link ${one.linkId}"),
    }.toISet(),
  );

  bool outlives(Holding? before) =>
      before != null &&
      (before.entryKey != entryKey || holders.containsAll(before.holders));
}
