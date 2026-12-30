import "package:flutter/foundation.dart";
import "package:ownsecret/session/model/device_store.dart";
import "package:ownsecret/session/model/kept.dart";
import "package:ownsecret/session/model/readiness.dart";
import "package:ownsecret/session/model/session.dart";
import "package:ownsecret/signup/model/new_account.dart";

final class MemoryDeviceStore implements DeviceStore {
  MemoryDeviceStore({this.readiness = const Readiness.ready()});

  final Readiness readiness;

  final ValueNotifier<Session> _held = ValueNotifier(const Session.signedOut());

  bool get isEmpty => _held.value == const Session.signedOut();

  @override
  Future<Kept> read() async => Kept.read(_held.value);

  @override
  Future<void> keep(SessionSignedIn session) async {
    _held.value = session;
  }

  @override
  Future<void> begin(NewAccount account) async {
    _held.value = Session.signedOut(begun: account);
  }

  @override
  Future<void> giveUp() async {
    if (_held.value is SessionSignedOut) {
      _held.value = const Session.signedOut();
    }
  }

  @override
  Future<void> wipe() async {
    _held.value = const Session.signedOut();
  }

  @override
  Future<bool> holdsAnother(String deviceId) async => false;

  @override
  Future<Readiness> ready(String named) async => readiness;

  @override
  bool get forgettable => false;
}
