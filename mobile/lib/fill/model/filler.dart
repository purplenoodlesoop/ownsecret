import "dart:convert";
import "dart:io";

import "package:fast_immutable_collections/fast_immutable_collections.dart";
import "package:flutter/foundation.dart";
import "package:flutter/services.dart";
import "package:ownsecret/fill/model/arrival.dart";
import "package:ownsecret/fill/model/login.dart";

enum FillerState { unavailable, off, empty, on }

abstract interface class Filler {
  bool get offered;

  Future<FillerState> state();

  Future<void> turnOn();

  Future<void> keep(IList<Login> logins);

  Future<void> wipe();

  Future<int> waiting();

  Future<IList<Arrival>> arrivals();

  Future<void> settled(String arrivalId, {Pick? pick});

  Future<IList<Pick>> picks();

  Future<void> forget(Pick pick);
}

final class PlatformFiller implements Filler {
  const PlatformFiller();

  static const channel = MethodChannel("ownsecret/fill");

  static bool get isHere =>
      !kIsWeb && (Platform.isAndroid || Platform.isIOS || Platform.isMacOS);

  @override
  bool get offered => true;

  @override
  Future<FillerState> state() async => FillerState.values.byName(
    await channel.invokeMethod<String>("state") ?? FillerState.unavailable.name,
  );

  @override
  Future<void> turnOn() => channel.invokeMethod<void>("turnOn");

  @override
  Future<void> keep(IList<Login> logins) => channel.invokeMethod<void>(
    "keep",
    jsonEncode(logins.map((login) => login.toJson()).toList()),
  );

  @override
  Future<void> wipe() => channel.invokeMethod<void>("wipe");

  @override
  Future<int> waiting() async =>
      await channel.invokeMethod<int>("waiting") ?? 0;

  @override
  Future<IList<Arrival>> arrivals() async =>
      (await _listed("arrivals")).map(Arrival.fromJson).toIList();

  @override
  Future<void> settled(String arrivalId, {Pick? pick}) =>
      channel.invokeMethod<void>("settled", {
        "arrival": arrivalId,
        ...?pick?.toJson(),
      });

  @override
  Future<IList<Pick>> picks() async =>
      (await _listed("picks")).map(Pick.fromJson).toIList();

  @override
  Future<void> forget(Pick pick) =>
      channel.invokeMethod<void>("forget", pick.toJson());

  Future<Iterable<Map<String, Object?>>> _listed(String method) async =>
      switch (jsonDecode(await channel.invokeMethod<String>(method) ?? "[]")) {
        final List<Object?> held => held.whereType<Map<String, Object?>>(),
        _ => const <Map<String, Object?>>[],
      };
}

final class NoFiller implements Filler {
  const NoFiller();

  @override
  bool get offered => false;

  @override
  Future<FillerState> state() async => FillerState.unavailable;

  @override
  Future<void> turnOn() async {}

  @override
  Future<void> keep(IList<Login> logins) async {}

  @override
  Future<void> wipe() async {}

  @override
  Future<int> waiting() async => 0;

  @override
  Future<IList<Arrival>> arrivals() async => const IListConst([]);

  @override
  Future<void> settled(String arrivalId, {Pick? pick}) async {}

  @override
  Future<IList<Pick>> picks() async => const IListConst([]);

  @override
  Future<void> forget(Pick pick) async {}
}
