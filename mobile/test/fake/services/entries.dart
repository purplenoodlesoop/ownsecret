import "package:grpc/grpc.dart";
import "package:ownsecret/cipher/model/bytes.dart";
import "package:ownsecret/cipher/model/cipher.dart";
import "package:ownsecret/gen/ownsecret/v1/entry.pbgrpc.dart";

import "../held.dart";
import "../world.dart";

final class FakeEntries extends EntriesServiceBase {
  FakeEntries(this.world);

  final World world;

  @override
  Future<ListEntriesResponse> listEntries(
    ServiceCall call,
    ListEntriesRequest request,
  ) async {
    final (account, device) = await world.caller(
      call,
      "/ownsecret.v1.Entries/ListEntries",
      request,
    );
    return ListEntriesResponse(
      entries: world.listFor(account.email),
      invitations: world.invitationsFor(account.email),
      sealedKeyMaterial: device.sealedKeyMaterial,
    );
  }

  @override
  Future<CreateEntryResponse> createEntry(
    ServiceCall call,
    CreateEntryRequest request,
  ) async {
    final (account, _) = await world.caller(
      call,
      "/ownsecret.v1.Entries/CreateEntry",
      request,
    );
    final held = (account.email, request.entryId);
    if (world.deleted.containsKey(held)) {
      world.forgetVersions(held);
    }
    final known = world.entries[held];
    if (known != null) {
      return CreateEntryResponse(entry: world.asOwned(held, known));
    }
    if (account.hasMoved &&
        !Cipher.isPresentlyKept(Bytes.of(request.sealedEntryKey))) {
      throw World.meanwhile;
    }
    final at = world.now;
    final row = FakeEntry(
      sealedEntryKey: request.sealedEntryKey,
      listedAt: at,
      sealedContent: request.sealedContent,
      updatedAt: at,
      version: 1,
    );
    world.entries[held] = row;
    world.tellEntry(held);
    return CreateEntryResponse(entry: world.asOwned(held, row));
  }

  @override
  Future<UpdateEntryResponse> updateEntry(
    ServiceCall call,
    UpdateEntryRequest request,
  ) async {
    final (account, _) = await world.caller(
      call,
      "/ownsecret.v1.Entries/UpdateEntry",
      request,
    );
    if (world.refusing.contains(request.entryId)) {
      throw const GrpcError.invalidArgument("That entry is refused.");
    }
    final held = (account.email, request.entryId);
    if (world.written(held, request.version, request.sealedContent)) {
      return UpdateEntryResponse(entry: world.asOwned(held, world.owns(held)));
    }
    world
      ..writable(
        held,
        version: request.version,
        sealedContent: request.sealedContent,
        keys: request.entryKeys,
      )
      ..revise(held, request.sealedContent, request.version)
      ..resealKeys(held, request.entryKeys)
      ..resealLinks(held, request.linkKeys)
      ..tellEntry(held);
    return UpdateEntryResponse(entry: world.asOwned(held, world.owns(held)));
  }

  @override
  Future<DeleteEntryResponse> deleteEntry(
    ServiceCall call,
    DeleteEntryRequest request,
  ) async {
    final (account, _) = await world.caller(
      call,
      "/ownsecret.v1.Entries/DeleteEntry",
      request,
    );
    final held = (account.email, request.entryId);
    world
      ..owns(held)
      ..keepDeleted(held, request.keptVersion.toInt())
      ..eraseEntry(held);
    return DeleteEntryResponse();
  }

  @override
  Future<KeepVersionResponse> keepVersion(
    ServiceCall call,
    KeepVersionRequest request,
  ) async {
    final (account, _) = await world.caller(
      call,
      "/ownsecret.v1.Entries/KeepVersion",
      request,
    );
    world.keepVersion((account.email, request.entryId), request);
    return KeepVersionResponse();
  }

  @override
  Future<ListVersionsResponse> listVersions(
    ServiceCall call,
    ListVersionsRequest request,
  ) async {
    final (account, _) = await world.caller(
      call,
      "/ownsecret.v1.Entries/ListVersions",
      request,
    );
    return world.versionsFor(account.email, request.entryId);
  }

  @override
  Future<ReadVersionResponse> readVersion(
    ServiceCall call,
    ReadVersionRequest request,
  ) async {
    final (account, _) = await world.caller(
      call,
      "/ownsecret.v1.Entries/ReadVersion",
      request,
    );
    return world.versionAt((
      account.email,
      request.entryId,
    ), request.version.toInt());
  }

  @override
  Future<RestoreEntryResponse> restoreEntry(
    ServiceCall call,
    RestoreEntryRequest request,
  ) async {
    final (account, _) = await world.caller(
      call,
      "/ownsecret.v1.Entries/RestoreEntry",
      request,
    );
    final held = (account.email, request.entryId);
    world.restore(held);
    return RestoreEntryResponse(entry: world.asOwned(held, world.owns(held)));
  }
}
