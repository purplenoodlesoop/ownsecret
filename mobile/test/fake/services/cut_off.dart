import "package:grpc/grpc.dart";
import "package:ownsecret/cipher/model/bytes.dart";
import "package:ownsecret/entries/model/message_room.dart";
import "package:ownsecret/gen/ownsecret/v1/common.pb.dart";
import "package:ownsecret/gen/ownsecret/v1/device.pb.dart";
import "package:ownsecret/gen/ownsecret/v1/sync.pb.dart";
import "package:protobuf/protobuf.dart";

import "../held.dart";
import "../world.dart";

extension CutOff on World {
  void fits(GeneratedMessage message) {
    if (message.writeToBuffer().length > MessageRoom.serverTakes) {
      throw const GrpcError.resourceExhausted(
        "That message is larger than this server accepts.",
      );
    }
  }

  Future<void> cutOff(
    FakeAccount account,
    FakeDevice calling,
    CutOffDeviceRequest request,
  ) async {
    if (request.deviceId == calling.id) {
      throw const GrpcError.failedPrecondition(
        "A device cannot cut itself off.",
      );
    }
    final cut = account.devices[request.deviceId];
    if (cut == null && request.deviceId.isNotEmpty) {
      throw const GrpcError.notFound("No such device.");
    }
    if (!request.hasIdentity()) {
      throw World.appTooOld;
    }
    if (request.accountKeyProof.isNotEmpty) {
      await proven(
        request.identity.signingKey,
        request.accountKey,
        request.accountKeyProof,
      );
    }
    if (request.hasContacts()) {
      current(account.email, request.contacts);
      contacts[account.email] = request.contacts;
    }
    final waiting = staged["${calling.id} ${request.cutOffId}"];
    if ((waiting?.length ?? 0) != request.stagedEntries) {
      throw const GrpcError.failedPrecondition(
        "Not every part of that cut-off is here; send them again.",
      );
    }
    final named = [...?waiting?.values, ...request.entries];
    _whole(account, request, named);
    final resealing = named.where((one) => one.sealedContent.isNotEmpty);
    for (final one in resealing) {
      writable(
        (account.email, one.entryId),
        version: one.version,
        sealedContent: one.sealedContent,
        keys: one.entryKeys,
      );
    }
    if (request.accountKeyProof.isEmpty) {
      proofs.remove(account.email);
    } else {
      proofs[account.email] = request.accountKeyProof;
    }
    if (cut != null) {
      dropDevice(account, cut);
    }
    final rekeyed = rekey(
      account,
      accountKey: request.accountKey,
      recoverySealed: request.recoverySealedKeyMaterial,
      identity: request.identity,
    );
    for (final device in rekeyed.devices.values.toList()) {
      final given = request.keyMaterial
          .where((one) => one.deviceId == device.id)
          .firstOrNull;
      rekeyed.devices[device.id] = device.changed(
        publicKey: device.renewedKey.isEmpty ? null : device.renewedKey,
        renewedKey: const [],
        vouch: given?.vouch ?? const [],
        sealedKeyMaterial: given?.sealedKeyMaterial ?? const [],
      );
    }
    resealVersions(rekeyed.email, named);
    for (final resealed in resealing) {
      final at = (rekeyed.email, resealed.entryId);
      if (entries.containsKey(at)) {
        revise(at, resealed.sealedContent, resealed.version);
        resealKeys(at, resealed.entryKeys);
        resealLinks(at, resealed.linkKeys);
      }
    }
    reholdLinks(
      rekeyed.email,
      request.links.where((link) => link.sealedSecret.isNotEmpty),
    );
    for (final held in request.held.where(
      (one) => one.sealedEntryKey.isNotEmpty,
    )) {
      _held(rekeyed.email, held);
    }
    this
      ..tell(
        rekeyed,
        WatchResponse(
          change: .keyMaterialWritten(
            KeyMaterialWritten(keyMaterial: request.keyMaterial),
          ),
        ),
      )
      ..tellDevices(rekeyed);
    for (final resealed in resealing) {
      tellEntry((rekeyed.email, resealed.entryId));
    }
    for (final held in request.held) {
      final at = sharedWith(rekeyed.email, held.entryId);
      if (at != null) {
        tellShares(at);
      }
    }
  }

  void _whole(
    FakeAccount account,
    CutOffDeviceRequest request,
    Iterable<ResealedEntry> resealing,
  ) {
    final email = account.email;
    final whole =
        Bytes.of(request.standingAccountKey) == Bytes.of(account.accountKey) &&
        resealing
            .map((one) => one.entryId)
            .toSet()
            .containsAll(
              entries.keys.where((at) => at.$1 == email).map((at) => at.$2),
            ) &&
        request.links
            .map((one) => one.linkId)
            .toSet()
            .containsAll(
              links.entries
                  .where((one) => one.value.owned.$1 == email)
                  .map((one) => one.key),
            ) &&
        request.held
            .map((one) => one.entryId)
            .toSet()
            .containsAll(
              shares.entries
                  .where((one) => one.value.containsKey(email))
                  .map((one) => one.key.$2),
            );
    if (!whole || request.namesKept && !namesAllKept(email, resealing)) {
      throw World.meanwhile;
    }
  }

  void _held(String email, HeldEntry held) {
    final at = sharedWith(email, held.entryId);
    if (at != null) {
      reshare(
        at,
        email,
        (share) => share.resealed(
          sealedEntryKey: held.sealedEntryKey,
          sealedName: held.sealedName,
        ),
      );
    }
  }
}
