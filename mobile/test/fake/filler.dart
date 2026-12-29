import "package:fast_immutable_collections/fast_immutable_collections.dart";
import "package:flutter/foundation.dart";
import "package:ownsecret/fill/model/arrival.dart";
import "package:ownsecret/fill/model/filler.dart";
import "package:ownsecret/fill/model/login.dart";

final class HeldFiller implements Filler {
  HeldFiller({FillerState state = FillerState.empty})
    : standing = ValueNotifier(state);

  final ValueNotifier<FillerState> standing;

  final ValueNotifier<IList<Login>?> copy = ValueNotifier(null);

  final writes = <IList<Login>>[];

  final arrived = <Arrival>[];

  final picked = <Pick>[];

  final settledAs = <String, Pick?>{};

  @override
  bool get offered => true;

  @override
  Future<FillerState> state() async => standing.value;

  @override
  Future<void> turnOn() async => standing.value = FillerState.empty;

  @override
  Future<void> keep(IList<Login> logins) async {
    writes.add(logins);
    copy.value = logins;
    standing.value = FillerState.on;
  }

  @override
  Future<void> wipe() async {
    copy.value = null;
    standing.value = FillerState.empty;
  }

  @override
  Future<int> waiting() async => arrived.length;

  @override
  Future<IList<Arrival>> arrivals() async => arrived.toIList();

  @override
  Future<void> settled(String arrivalId, {Pick? pick}) async {
    settledAs[arrivalId] = pick;
    arrived.removeWhere((arrival) => arrival.id == arrivalId);
  }

  @override
  Future<IList<Pick>> picks() async => picked.toIList();

  @override
  Future<void> forget(Pick pick) async => picked.remove(pick);
}
