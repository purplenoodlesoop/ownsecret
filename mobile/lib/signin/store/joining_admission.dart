part of "joining.dart";

extension on StoreAcc<Joining> {
  Stream<Edit<Joining>> _letIn(
    AddressPair pair,
    JoiningWaiting waiting,
    JoinApproved approved,
  ) async* {
    final reached = waiting.reached;
    final opened = reached == null
        ? null
        : await read(cipher).openAcrossJoin(
            sealingSeed: waiting.device.sealingSeed!,
            reached: reached,
            sealed: Bytes.of(approved.sealedKeyMaterial),
          );
    final material = opened == null ? null : KeyMaterial.decode(opened);
    if (material == null) {
      yield* _back("What came back is not from behind those digits.");
      return;
    }
    sessionKept(
      this,
      SessionSignedIn(
        account: Account(
          server: pair.server,
          email: pair.email,
          accountId: approved.accountId,
          deviceId: approved.deviceId,
        ),
        device: waiting.device,
        material: material,
      ),
    );
    yield (_) => const Joining.idle();
  }

  Stream<Edit<Joining>> _giveUp() async* {
    if (current case JoiningWaiting(
      :final server,
      :final joinRequestId,
      :final device,
    )) {
      await _forget(server, joinRequestId, device);
      yield* _back("You gave up the request.");
    }
  }

  Future<void> _forget(
    ServerAddress server,
    String joinRequestId,
    DeviceSecrets device,
  ) async {
    try {
      await answered(
        server,
        (client) => client.devices.cancelJoin(
          CancelJoinRequest(joinRequestId: joinRequestId),
          options: client.unary(),
        ),
        provenBy: KeyProver.of(read(cipher), device),
      );
    } on CallFailure catch (_) {
      return;
    }
  }

  Stream<Edit<Joining>> _back(String reason) async* {
    entranceReturned(this, reason);
    yield (_) => const Joining.idle();
  }
}

extension on DeviceSecrets {
  String get _joinKey => "request-join-${base64Url.encode(signingKey.value)}";
}

extension on contract.JoinOutcome {
  String get _why {
    if (this == contract.JoinOutcome.JOIN_OUTCOME_REFUSED) {
      return "That device turned this one away.";
    }
    if (this == contract.JoinOutcome.JOIN_OUTCOME_CANCELLED) {
      return "The request was given up.";
    }
    if (this == contract.JoinOutcome.JOIN_OUTCOME_EXPIRED) {
      return "Nobody answered the request in time.";
    }
    return "The request is over.";
  }
}

extension on GrpcError {
  String get _lostReason => worthAnotherTry
      ? CallFailure.unreachableReason
      : (message ?? CallFailure.refusedReason);
}
