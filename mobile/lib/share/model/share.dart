import "package:fast_immutable_collections/fast_immutable_collections.dart";
import "package:freezed_annotation/freezed_annotation.dart";
import "package:ownsecret/gen/ownsecret/v1/common.pb.dart" as pb;

part "share.freezed.dart";

@freezed
sealed class Recipients with _$Recipients {
  const factory Recipients.asking() = RecipientsAsking;

  const factory Recipients.known({
    required String entryId,
    required IList<pb.Recipient> held,
    required IList<pb.Link> links,
  }) = RecipientsKnown;

  const factory Recipients.unknown(String reason) = RecipientsUnknown;
}

@freezed
sealed class Invite with _$Invite {
  const factory Invite.idle() = InviteIdle;

  const factory Invite.working() = InviteWorking;

  const factory Invite.failed(String reason) = InviteFailed;

  const factory Invite.keyChanged({
    required String entryId,
    required String email,
  }) = InviteKeyChanged;
}
