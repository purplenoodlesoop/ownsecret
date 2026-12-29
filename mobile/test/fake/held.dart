import "dart:async";

import "package:ownsecret/cipher/model/bytes.dart";
import "package:ownsecret/cipher/model/cipher.dart";
import "package:ownsecret/cipher/model/keys.dart" show KeyForm;
import "package:ownsecret/gen/ownsecret/v1/common.pb.dart";
import "package:ownsecret/gen/ownsecret/v1/sync.pb.dart";
import "package:ownsecret/lattice/model/lattice_library.dart";

import "held_joins.dart";

export "held_joins.dart";
export "held_vault.dart";

typedef Owned = (String owner, String entryId);

final class FakeAccount {
  FakeAccount({
    required this.id,
    required this.email,
    required this.identity,
    required this.recoverySealed,
    required this.accountKey,
    Map<String, FakeDevice>? devices,
    Map<String, FakeJoin>? joins,
  }) : devices = devices ?? {},
       joins = joins ?? {};

  final String id;

  final String email;

  final AccountIdentity identity;

  final List<int> recoverySealed;

  final List<int> accountKey;

  final Map<String, FakeDevice> devices;

  final Map<String, FakeJoin> joins;

  bool get hasMoved => !Bytes.of(identity.signingKey).isFormerKey;

  FakeAccount rekeyed({
    List<int>? accountKey,
    List<int>? recoverySealed,
    AccountIdentity? identity,
  }) => FakeAccount(
    id: id,
    email: email,
    identity: identity ?? this.identity,
    recoverySealed: recoverySealed ?? this.recoverySealed,
    accountKey: accountKey ?? this.accountKey,
    devices: devices,
    joins: joins,
  );
}

final class FakeDevice {
  FakeDevice({
    required this.id,
    required this.name,
    required this.publicKey,
    required this.signingKey,
    required this.sealedKeyMaterial,
    this.renewedKey = const <int>[],
    this.vouch = const <int>[],
    List<StreamController<WatchResponse>>? watchers,
  }) : watchers = watchers ?? [];

  final String id;

  final String name;

  final List<int> publicKey;

  final List<int> signingKey;

  final List<int> sealedKeyMaterial;

  final List<int> renewedKey;

  final List<int> vouch;

  final List<StreamController<WatchResponse>> watchers;

  Device get told => Device(
    deviceId: id,
    name: name,
    publicKey: publicKey,
    signingKey: signingKey,
    renewedKey: renewedKey,
    vouch: vouch,
  );

  FakeDevice changed({
    List<int>? publicKey,
    List<int>? renewedKey,
    List<int>? vouch,
    List<int>? sealedKeyMaterial,
  }) => FakeDevice(
    id: id,
    name: name,
    publicKey: publicKey ?? this.publicKey,
    renewedKey: renewedKey ?? this.renewedKey,
    vouch: vouch ?? this.vouch,
    signingKey: signingKey,
    sealedKeyMaterial: sealedKeyMaterial ?? this.sealedKeyMaterial,
    watchers: watchers,
  );
}

final class Standing {
  const Standing({
    required this.keys,
    required this.material,
    required this.askingKey,
    required this.commitment,
    required this.opening,
  });

  final Cipher keys;

  final Bytes material;

  final List<int> askingKey;

  final List<int> commitment;

  final List<int> opening;

  Future<List<int>> insteadOfOffer(List<int> theirs) async =>
      (await keys.joinOfferOf(
        accountSeed: material,
        offering: Bytes.of(theirs),
      )).offer.value;

  Future<List<int>> insteadOfAnswer(List<int> offer) async =>
      (await keys.askingSideOf(
        offering: Bytes.of(const []),
        accountOffer: Bytes.of(offer),
        opening: Bytes.of(opening),
      ))!.answer.value;

  static Future<Standing> between() async {
    const keys = Cipher(LatticeLibrary());
    final opening = keys.mintOpening();
    return Standing(
      keys: keys,
      material: keys.mintKey(),
      askingKey: (await keys.mintDeviceSecrets()).sealingKey!.value,
      commitment: (await keys.joinCommitmentOf(opening)).value,
      opening: opening.value,
    );
  }
}
