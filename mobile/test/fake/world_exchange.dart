import "package:fixnum/fixnum.dart";
import "package:grpc/grpc.dart";
import "package:ownsecret/cipher/model/bytes.dart";
import "package:ownsecret/cipher/model/cipher.dart";
import "package:ownsecret/gen/ownsecret/v1/common.pb.dart";
import "package:ownsecret/gen/ownsecret/v1/share.pb.dart";
import "package:ownsecret/gen/ownsecret/v1/sync.pb.dart";

import "held.dart";
import "world.dart";

extension WorldExchange on World {
  static const stale = GrpcError.aborted(
    "Those contacts were written over another version.",
  );

  static const noProof = GrpcError.invalidArgument(
    "That proof does not tie that key to the account's identity.",
  );

  Recipient recipient(String email, FakeShare share) {
    final account = byEmail(email);
    final posing = interloper.value;
    final seen = posing != null && posing.aims(email);
    return Recipient(
      email: email,
      sharedAtMillis: Int64(share.sharedAt),
      accepted: share.accepted,
      accountKey: seen
          ? posing.accountKey.value
          : account?.accountKey ?? const <int>[],
      identityKey: seen
          ? posing.identityKey.value
          : account?.identity.signingKey ?? const <int>[],
      accountKeyProof: seen
          ? posing.proof.value
          : proofs[email] ?? const <int>[],
      shareAnswer: seen && share.answer.isNotEmpty
          ? posing.answer.value
          : share.answer,
    );
  }

  LookupRecipientResponse lookedUp(FakeAccount account) {
    final posing = interloper.value;
    return posing != null && posing.aims(account.email)
        ? LookupRecipientResponse(
            accountKey: posing.accountKey.value,
            identityKey: posing.identityKey.value,
            accountKeyProof: posing.proof.value,
          )
        : LookupRecipientResponse(
            accountKey: account.accountKey,
            identityKey: account.identity.signingKey,
            accountKeyProof: proofs[account.email] ?? const <int>[],
          );
  }

  Future<void> proven(
    List<int> identityKey,
    List<int> accountKey,
    List<int> proof,
  ) async {
    if (!await cipher.provesAccountKey(
      identityKey: Bytes.of(identityKey),
      accountKey: Bytes.of(accountKey),
      proof: Bytes.of(proof),
    )) {
      throw noProof;
    }
  }

  SealedContacts contactsOf(String email) =>
      contacts[email] ?? SealedContacts(version: Int64.ZERO);

  void current(String email, SealedContacts written) {
    if (written.version != contactsOf(email).version + 1) {
      throw stale;
    }
    if (written.sealed.isEmpty) {
      throw const GrpcError.invalidArgument("Sealed contacts are not empty.");
    }
  }

  List<String> invitedBy(String email) => {
    for (final shared in shares.entries.where((one) => one.key.$1 == email))
      ...shared.value.keys,
  }.toList();

  void answer(FakeAccount account, AnswerInvitationRequest request) {
    final held = sharedWith(account.email, request.entryId);
    final share = held == null ? null : sharedOf(held)[account.email];
    if (held == null ||
        share == null ||
        share.accepted ||
        share.commitment.isEmpty) {
      throw const GrpcError.notFound("No such invitation is waiting.");
    }
    if (request.shareAnswer.length != Cipher.openingLength) {
      throw const GrpcError.invalidArgument("An answer is 32 bytes.");
    }
    if (share.answer.isNotEmpty) {
      return;
    }
    reshare(held, account.email, (one) => one.answered(request.shareAnswer));
    tellShares(held);
  }

  Future<void> reveal(FakeAccount account, RevealShareRequest request) async {
    final held = (account.email, request.entryId);
    owns(held);
    final at = World.folded(request.email);
    final share = sharedOf(held)[at];
    if (share == null || share.accepted || share.commitment.isEmpty) {
      throw const GrpcError.notFound("No such invitation is waiting.");
    }
    if (share.answer.isEmpty) {
      throw const GrpcError.failedPrecondition("No answer has come yet.");
    }
    if (!await cipher.opens(
      Bytes.of(request.shareOpening),
      Bytes.of(share.commitment),
    )) {
      throw const GrpcError.invalidArgument("That opening opens nothing.");
    }
    if (share.opening.isNotEmpty) {
      return;
    }
    final opened = share.revealed(request.shareOpening);
    reshare(held, at, (_) => opened);
    this
      ..tellAt(
        at,
        WatchResponse(
          change: .invitationWaiting(
            InvitationWaiting(invitation: asInvitation(held, opened, at)),
          ),
        ),
      )
      ..tellShares(held);
  }
}
