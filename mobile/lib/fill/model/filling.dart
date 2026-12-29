import "package:fast_immutable_collections/fast_immutable_collections.dart";
import "package:freezed_annotation/freezed_annotation.dart";
import "package:ownsecret/fill/model/arrival.dart";
import "package:ownsecret/fill/model/filler.dart";
import "package:ownsecret/fill/model/login.dart";

part "filling.freezed.dart";

@freezed
abstract class Filling with _$Filling {
  const factory Filling({
    @Default(FillerState.unavailable) FillerState state,
    @Default(0) int waiting,
    @Default(IListConst<Pick>([])) IList<Pick> picks,
    IList<Login>? kept,
    String? trouble,
  }) = _Filling;

  const Filling._();

  Filling get sealed => copyWith(kept: null);

  Filling failing(String reason) => copyWith(trouble: reason);

  bool stands(IList<Login> logins) => state == FillerState.on && kept == logins;
}

@freezed
sealed class Arrivals with _$Arrivals {
  const factory Arrivals.sealed() = ArrivalsSealed;

  const factory Arrivals.opened(IList<Arrival> held) = ArrivalsOpened;

  const factory Arrivals.refused(String reason) = ArrivalsRefused;

  const Arrivals._();

  Arrival? arrival(String arrivalId) => switch (this) {
    ArrivalsOpened(:final held) =>
      held.where((arrival) => arrival.id == arrivalId).firstOrNull,
    ArrivalsSealed() || ArrivalsRefused() => null,
  };

  Arrivals without(String arrivalId) => switch (this) {
    ArrivalsOpened(:final held) => Arrivals.opened(
      held.where((arrival) => arrival.id != arrivalId).toIList(),
    ),
    final Arrivals other => other,
  };
}
