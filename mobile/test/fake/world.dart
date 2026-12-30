import "dart:async";
import "dart:convert";

import "package:flutter/foundation.dart";
import "package:grpc/grpc.dart";
import "package:ownsecret/cipher/model/bytes.dart";
import "package:ownsecret/cipher/model/cipher.dart";
import "package:ownsecret/gen/ownsecret/v1/account.pb.dart";
import "package:ownsecret/gen/ownsecret/v1/common.pb.dart";
import "package:ownsecret/gen/ownsecret/v1/device.pb.dart";

import "held.dart";
import "interloper.dart";

export "interloper.dart";
export "world_entries.dart";
export "world_exchange.dart";
export "world_joins.dart";
export "world_links.dart";
export "world_proofs.dart";
export "world_telling.dart";
export "world_versions.dart";

final class World {
  World({required this.cipher, this.permitted, Bytes? name})
    : name = ValueNotifier(name ?? Bytes.of(utf8.encode("a server in a test")));

  static const notOurs = GrpcError.unauthenticated(
    "This device is not one of ours.",
  );

  static const notProven = GrpcError.permissionDenied(
    "That proof was made too far from now.",
  );

  static const notKnown = GrpcError.permissionDenied(
    "This server does not know this device.",
  );

  static const overtaken = GrpcError.failedPrecondition(
    "That entry was written meanwhile; read it again.",
  );

  static const appTooOld = GrpcError.failedPrecondition(
    "This version of the app is too old for this account. Update it.",
  );

  static const meanwhile = GrpcError.failedPrecondition(
    "This account has changed meanwhile; read it again and repeat.",
  );

  static const notThisServer = GrpcError.aborted(
    "That proof was made for another server.",
  );

  static const daysKept = 30;

  static const proofWindow = Duration(minutes: 5);

  final ValueNotifier<Bytes> name;

  final Cipher cipher;

  final List<String>? permitted;

  final accounts = <String, FakeAccount>{};

  final entries = <Owned, FakeEntry>{};

  final refusing = <String>{};

  final shares = <Owned, Map<String, FakeShare>>{};

  final links = <String, FakeLink>{};

  final opened = <String>[];

  final kept = <Owned, Map<int, FakeVersion>>{};

  final deleted = <Owned, FakeDeletion>{};

  final ValueNotifier<bool> keepsNothing = ValueNotifier(false);

  bool get keepsVersions => !former.value && !keepsNothing.value;

  final spent = <String>{};

  final madeUnder = <String, CreateAccountResponse>{};

  final letIn = <String, WatchJoinResponse>{};

  final joinsWatched = <String>{};

  final removed = <Bytes>{};

  final staged = <String, Map<String, ResealedEntry>>{};

  final invitedUnder = <String, (Owned, String)>{};

  final ValueNotifier<bool> former = ValueNotifier(false);

  final ValueNotifier<Duration> ahead = ValueNotifier(Duration.zero);

  GrpcError get unprovenCall => former.value ? notOurs : notProven;

  final challenges = <String>{};

  final proofs = <String, List<int>>{};

  final contacts = <String, SealedContacts>{};

  final ValueNotifier<Interloper?> interloper = ValueNotifier(null);

  final ValueNotifier<Standing?> standing = ValueNotifier(null);

  final ValueNotifier<List<int>?> insteadOfSealedMaterial = ValueNotifier(null);

  final ValueNotifier<bool> closed = ValueNotifier(false);

  final ValueNotifier<int> _minted = ValueNotifier(0);

  final ValueNotifier<int> _watchesAsked = ValueNotifier(0);

  int get now {
    _minted.value = _minted.value + 1;
    return _minted.value;
  }

  String mint(String what) => "$what-$now";

  static String folded(String email) => email.toLowerCase();

  AddressAvailability availabilityOf(String email) {
    final at = folded(email);
    if (accounts.containsKey(at)) {
      return AddressAvailability.ADDRESS_AVAILABILITY_TAKEN;
    }
    final list = permitted;
    if (list != null && !list.map(folded).contains(at)) {
      return AddressAvailability.ADDRESS_AVAILABILITY_NOT_PERMITTED;
    }
    return AddressAvailability.ADDRESS_AVAILABILITY_AVAILABLE;
  }

  FakeAccount? byEmail(String email) => accounts[folded(email)];

  (FakeAccount, FakeJoin)? byJoin(String joinRequestId) {
    for (final account in accounts.values) {
      final join = account.joins[joinRequestId];
      if (join != null) {
        return (account, join);
      }
    }
    return null;
  }

  FakeDevice joined(
    FakeAccount account,
    NewDevice asking, {
    List<int> sealedKeyMaterial = const <int>[],
    List<int>? vouch,
  }) {
    final device = FakeDevice(
      id: mint("device"),
      name: asking.name,
      publicKey: asking.publicKey,
      signingKey: asking.signingKey,
      sealedKeyMaterial: sealedKeyMaterial,
      vouch: vouch ?? asking.vouch,
    );
    account.devices[device.id] = device;
    return device;
  }

  FakeAccount rekey(
    FakeAccount account, {
    List<int>? accountKey,
    List<int>? recoverySealed,
    AccountIdentity? identity,
  }) => accounts[account.email] = account.rekeyed(
    identity: identity,
    accountKey: accountKey,
    recoverySealed: recoverySealed,
  );

  int get watchesAsked => _watchesAsked.value;

  void watchAsked() => _watchesAsked.value = _watchesAsked.value + 1;

  void hangUp() {
    closed.value = true;
    endWatches();
    for (final account in accounts.values) {
      for (final join in account.joins.values) {
        unawaited(join.close());
      }
    }
  }

  void comeBack() => closed.value = false;

  void endWatches() {
    for (final account in accounts.values) {
      account.devices.values.forEach(_letGo);
    }
  }

  void dropDevice(FakeAccount account, FakeDevice device) {
    account.devices.remove(device.id);
    removed.add(Bytes.of(device.signingKey));
    for (final watching in device.watchers) {
      watching.addError(notOurs);
    }
    _letGo(device);
  }

  void dropAll(String email) {
    final account = accounts[email]!;
    for (final device in account.devices.values.toList()) {
      dropDevice(account, device);
    }
  }

  static void _letGo(FakeDevice device) {
    for (final watching in device.watchers) {
      unawaited(watching.close());
    }
    device.watchers.clear();
  }
}
