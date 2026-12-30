import "package:grpc/grpc.dart";
import "package:ownsecret/cipher/model/bytes.dart";
import "package:ownsecret/cipher/model/cipher.dart";
import "package:ownsecret/cipher/model/keys.dart";
import "package:ownsecret/gen/ownsecret/v1/account.pbgrpc.dart";
import "package:ownsecret/gen/ownsecret/v1/common.pb.dart";

import "../held.dart";
import "../world.dart";

final class FakeAccounts extends AccountsServiceBase {
  FakeAccounts(this.world);

  final World world;

  @override
  Future<CheckAddressResponse> checkAddress(
    ServiceCall call,
    CheckAddressRequest request,
  ) async =>
      CheckAddressResponse(availability: world.availabilityOf(request.email));

  @override
  Future<CreateAccountResponse> createAccount(
    ServiceCall call,
    CreateAccountRequest request,
  ) async {
    await world.provenAs(
      call,
      "/ownsecret.v1.Accounts/CreateAccount",
      request,
      request.device,
    );
    final there = world.accounts[World.folded(request.email)];
    final key = Bytes.of(request.device.signingKey);
    for (final device in there?.devices.values ?? const <FakeDevice>[]) {
      if (Bytes.of(device.signingKey) == key) {
        return CreateAccountResponse(accountId: there!.id, deviceId: device.id);
      }
    }
    final availability = world.availabilityOf(request.email);
    if (availability == AddressAvailability.ADDRESS_AVAILABILITY_TAKEN) {
      throw const GrpcError.alreadyExists("That address is taken.");
    }
    if (availability ==
        AddressAvailability.ADDRESS_AVAILABILITY_NOT_PERMITTED) {
      throw const GrpcError.permissionDenied(
        "That address may not sign up here.",
      );
    }
    if (request.accountKeyProof.isNotEmpty) {
      await world.proven(
        request.identity.signingKey,
        request.accountKey,
        request.accountKeyProof,
      );
    }
    final account = FakeAccount(
      id: world.mint("account"),
      email: World.folded(request.email),
      identity: request.identity,
      recoverySealed: request.recoverySealedKeyMaterial,
      accountKey: request.accountKey,
    );
    world.accounts[account.email] = account;
    if (request.accountKeyProof.isNotEmpty) {
      world.proofs[account.email] = request.accountKeyProof;
    }
    final device = world.joined(account, request.device);
    return CreateAccountResponse(accountId: account.id, deviceId: device.id);
  }

  @override
  Future<BeginRecoveryResponse> beginRecovery(
    ServiceCall call,
    BeginRecoveryRequest request,
  ) async {
    final challenge = world.mint("challenge");
    world.challenges.add(challenge);
    return BeginRecoveryResponse(challenge: challenge);
  }

  @override
  Future<RecoverResponse> recover(
    ServiceCall call,
    RecoverRequest request,
  ) async {
    await world.provenAs(
      call,
      "/ownsecret.v1.Accounts/Recover",
      request,
      request.device,
    );
    if (!world.challenges.remove(request.challenge)) {
      throw const GrpcError.permissionDenied(
        "That recovery has been answered already; ask again.",
      );
    }
    for (final account in world.accounts.values) {
      if (Bytes.of(account.identity.signingKey).classical ==
          Bytes.of(request.identity.signingKey).classical) {
        await _proving(world, account, request);
        final device = world.joined(account, request.device);
        world.tellDevices(account);
        return RecoverResponse(
          accountId: account.id,
          deviceId: device.id,
          recoverySealedKeyMaterial: account.recoverySealed,
          email: account.email,
        );
      }
    }
    throw const GrpcError.notFound("No account here answers to those words.");
  }

  @override
  Future<DeleteAccountResponse> deleteAccount(
    ServiceCall call,
    DeleteAccountRequest request,
  ) async {
    final (account, _) = await world.caller(
      call,
      "/ownsecret.v1.Accounts/DeleteAccount",
      request,
    );
    world.forgetEntries(account.email);
    for (final device in account.devices.values.toList()) {
      world.dropDevice(account, device);
    }
    world.accounts.remove(account.email);
    world.proofs.remove(account.email);
    world.contacts.remove(account.email);
    return DeleteAccountResponse();
  }

  @override
  Future<ProveAccountKeyResponse> proveAccountKey(
    ServiceCall call,
    ProveAccountKeyRequest request,
  ) async {
    final (account, _) = await world.caller(
      call,
      "/ownsecret.v1.Accounts/ProveAccountKey",
      request,
    );
    await world.proven(
      account.identity.signingKey,
      account.accountKey,
      request.accountKeyProof,
    );
    world.proofs[account.email] = request.accountKeyProof;
    return ProveAccountKeyResponse();
  }

  @override
  Future<GetAccountKeyProofResponse> getAccountKeyProof(
    ServiceCall call,
    GetAccountKeyProofRequest request,
  ) async {
    final (account, _) = await world.caller(
      call,
      "/ownsecret.v1.Accounts/GetAccountKeyProof",
      request,
    );
    return GetAccountKeyProofResponse(
      accountKeyProof: world.proofs[account.email] ?? const <int>[],
    );
  }

  static Future<void> _proving(
    World world,
    FakeAccount account,
    RecoverRequest request,
  ) async {
    final held =
        (!account.hasMoved ||
            Bytes.of(account.identity.signingKey) ==
                Bytes.of(request.identity.signingKey)) &&
        await world.cipher.verifiesAs(
          Bytes.of(request.identity.signingKey),
          world.cipher.recoveryMessage(
            challenge: request.challenge,
            sealingKey: Bytes.of(request.device.publicKey),
            signingKey: Bytes.of(request.device.signingKey),
          ),
          Bytes.of(request.deviceSignature),
        );
    if (!held) {
      throw const GrpcError.permissionDenied("Those words sign nothing here.");
    }
  }
}
