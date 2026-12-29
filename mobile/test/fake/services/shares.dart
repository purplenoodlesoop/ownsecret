import "package:grpc/grpc.dart";
import "package:ownsecret/gen/ownsecret/v1/share.pbgrpc.dart";

import "../world.dart";
import "inviting.dart";

final class FakeShares extends SharesServiceBase {
  FakeShares(this.world);

  final World world;

  @override
  Future<LookupRecipientResponse> lookupRecipient(
    ServiceCall call,
    LookupRecipientRequest request,
  ) async {
    await world.caller(call, "/ownsecret.v1.Shares/LookupRecipient", request);
    final account = world.byEmail(request.email);
    if (account == null) {
      throw const GrpcError.notFound(
        "No account is registered under that address.",
      );
    }
    return world.lookedUp(account);
  }

  @override
  Future<InviteShareResponse> inviteShare(
    ServiceCall call,
    InviteShareRequest request,
  ) async {
    final (account, _) = await world.caller(
      call,
      "/ownsecret.v1.Shares/InviteShare",
      request,
    );
    await world.invite(account, request);
    return InviteShareResponse();
  }

  @override
  Future<AcceptInvitationResponse> acceptInvitation(
    ServiceCall call,
    AcceptInvitationRequest request,
  ) async {
    final (account, _) = await world.caller(
      call,
      "/ownsecret.v1.Shares/AcceptInvitation",
      request,
    );
    final held = world.sharedWith(account.email, request.entryId);
    final share = held == null ? null : world.sharedOf(held)[account.email];
    if (held == null || share == null || share.accepted) {
      throw const GrpcError.notFound("No invitation is waiting here.");
    }
    final taken = share.taken(world.now);
    world
      ..reshare(held, account.email, (_) => taken)
      ..tellShared(held, account.email, taken)
      ..tellShares(held);
    return AcceptInvitationResponse(entry: world.asShared(held, taken));
  }

  @override
  Future<ListSharesResponse> listShares(
    ServiceCall call,
    ListSharesRequest request,
  ) async {
    final (account, _) = await world.caller(
      call,
      "/ownsecret.v1.Shares/ListShares",
      request,
    );
    final held = (account.email, request.entryId);
    world.owns(held);
    return ListSharesResponse(
      recipients: world.recipientsOf(held),
      links: world.linksOf(held),
    );
  }

  @override
  Future<RevokeShareResponse> revokeShare(
    ServiceCall call,
    RevokeShareRequest request,
  ) async {
    final (account, _) = await world.caller(
      call,
      "/ownsecret.v1.Shares/RevokeShare",
      request,
    );
    final held = (account.email, request.entryId);
    final at = World.folded(request.email);
    world.owns(held);
    if (!world.sharedOf(held).containsKey(at)) {
      throw const GrpcError.notFound("That entry is not shared with them.");
    }
    world
      ..writable(
        held,
        version: request.version,
        sealedContent: request.sealedContent,
        keys: request.entryKeys,
        without: at,
      )
      ..shares[held]?.remove(at)
      ..revise(held, request.sealedContent, request.version)
      ..resealKeys(held, request.entryKeys)
      ..resealLinks(held, request.linkKeys)
      ..tellGone(at, request.entryId, shared: true)
      ..tellEntry(held)
      ..tellShares(held);
    return RevokeShareResponse();
  }

  @override
  Future<DropShareResponse> dropShare(
    ServiceCall call,
    DropShareRequest request,
  ) async {
    final (account, _) = await world.caller(
      call,
      "/ownsecret.v1.Shares/DropShare",
      request,
    );
    final held = world.sharedWith(account.email, request.entryId);
    if (held == null) {
      throw const GrpcError.permissionDenied(
        "That entry is not shared with this account.",
      );
    }
    world
      ..shares[held]?.remove(account.email)
      ..tellGone(account.email, request.entryId, shared: true)
      ..tellShares(held);
    return DropShareResponse();
  }

  @override
  Future<AnswerInvitationResponse> answerInvitation(
    ServiceCall call,
    AnswerInvitationRequest request,
  ) async {
    final (account, _) = await world.caller(
      call,
      "/ownsecret.v1.Shares/AnswerInvitation",
      request,
    );
    world.answer(account, request);
    return AnswerInvitationResponse();
  }

  @override
  Future<RevealShareResponse> revealShare(
    ServiceCall call,
    RevealShareRequest request,
  ) async {
    final (account, _) = await world.caller(
      call,
      "/ownsecret.v1.Shares/RevealShare",
      request,
    );
    await world.reveal(account, request);
    return RevealShareResponse();
  }

  @override
  Future<GetContactsResponse> getContacts(
    ServiceCall call,
    GetContactsRequest request,
  ) async {
    final (account, _) = await world.caller(
      call,
      "/ownsecret.v1.Shares/GetContacts",
      request,
    );
    return GetContactsResponse(
      contacts: world.contactsOf(account.email),
      invitedEmails: world.invitedBy(account.email),
    );
  }

  @override
  Future<WriteContactsResponse> writeContacts(
    ServiceCall call,
    WriteContactsRequest request,
  ) async {
    final (account, _) = await world.caller(
      call,
      "/ownsecret.v1.Shares/WriteContacts",
      request,
    );
    world.current(account.email, request.contacts);
    world.contacts[account.email] = request.contacts;
    return WriteContactsResponse();
  }
}
