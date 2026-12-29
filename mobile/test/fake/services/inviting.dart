import "package:grpc/grpc.dart";
import "package:ownsecret/cipher/model/cipher.dart";
import "package:ownsecret/cipher/model/purpose.dart";
import "package:ownsecret/gen/ownsecret/v1/share.pb.dart";
import "package:ownsecret/gen/ownsecret/v1/sync.pb.dart";

import "../held.dart";
import "../world.dart";

extension Inviting on World {
  Future<void> invite(FakeAccount account, InviteShareRequest request) async {
    final held = (account.email, request.entryId);
    owns(held);
    final at = World.folded(request.email);
    if (at == account.email) {
      throw const GrpcError.invalidArgument(
        "That is this account's own address.",
      );
    }
    final invited = byEmail(at);
    if (invited == null) {
      throw const GrpcError.notFound(
        "No account is registered under that address.",
      );
    }
    final commitment = request.shareCommitment;
    if (commitment.isNotEmpty && commitment.length != Cipher.openingLength) {
      throw const GrpcError.invalidArgument("A commitment is 32 bytes.");
    }
    if (request.hasContacts()) {
      current(account.email, request.contacts);
    }
    final before = invitedUnder[request.idempotencyKey];
    if (before != null) {
      if (former.value || sharedOf(held).containsKey(at)) {
        return;
      }
      throw const GrpcError.failedPrecondition(
        "That invitation has ended; make another.",
      );
    }
    if (sharedOf(held).containsKey(at)) {
      throw const GrpcError.alreadyExists(
        "That entry is already shared with them, or an invitation to it is "
        "already waiting.",
      );
    }
    final share = await _landing(invited, request);
    shares.putIfAbsent(held, () => {})[at] = share;
    invitedUnder[request.idempotencyKey] = (held, at);
    if (request.hasContacts()) {
      contacts[account.email] = request.contacts;
    }
    this
      ..tellAt(
        at,
        WatchResponse(
          change: .invitationWaiting(
            InvitationWaiting(invitation: asInvitation(held, share, at)),
          ),
        ),
      )
      ..tellShares(held);
  }

  Future<FakeShare> _landing(
    FakeAccount invited,
    InviteShareRequest request,
  ) async {
    final posing = interloper.value;
    final seen = posing != null && posing.aims(invited.email);
    return FakeShare(
      sealedEntryKey: seen
          ? await posing.resealed(
              cipher,
              request.sealedEntryKey,
              invited.accountKey,
              Purpose.entryKey(request.entryId),
            )
          : request.sealedEntryKey,
      sealedName: seen
          ? await posing.resealed(
              cipher,
              request.sealedName,
              invited.accountKey,
              Purpose.entryName(request.entryId),
            )
          : request.sealedName,
      sharedAt: now,
      accepted: false,
      commitment: request.shareCommitment,
    );
  }
}
