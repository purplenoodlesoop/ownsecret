import "package:fast_immutable_collections/fast_immutable_collections.dart";
import "package:flutter/services.dart";
import "package:ownsecret/session/model/kept.dart";
import "package:ownsecret/session/model/readiness.dart";
import "package:ownsecret/session/model/session.dart";
import "package:ownsecret/signup/model/new_account.dart";

abstract interface class DeviceStore {
  Future<Kept> read();

  Future<void> keep(SessionSignedIn session);

  Future<void> begin(NewAccount account);

  Future<void> giveUp();

  Future<void> wipe();

  Future<bool> holdsAnother(String deviceId);

  Future<Readiness> ready(String named);

  bool get forgettable;
}

enum KeptRefusal {
  refused,
  forgotten;

  static const _dropped = IListConst([
    "keypermanentlyinvalidated",
    "invalidatedkey",
    "errsecinvalidkeyref",
  ]);

  static KeptRefusal of(PlatformException thrown) {
    final said = "${thrown.code} ${thrown.message} ${thrown.details}"
        .toLowerCase();
    return _dropped.any(said.contains) ? forgotten : refused;
  }
}

extension DeviceStoreReadying on DeviceStore {
  Future<String?> refusal(String named) async => switch (await ready(named)) {
    ReadinessReady() => null,
    ReadinessRefused(:final reason) => reason,
  };
}
