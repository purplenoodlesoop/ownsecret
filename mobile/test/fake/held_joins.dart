import "dart:async";

import "package:ownsecret/gen/ownsecret/v1/common.pb.dart";
import "package:ownsecret/gen/ownsecret/v1/device.pb.dart";

final class FakeJoin {
  FakeJoin({
    required this.id,
    required this.device,
    required this.commitment,
    this.accountOffer,
    this.opening,
    this.answer,
    this.over = false,
    StreamController<WatchJoinResponse>? controller,
  }) : controller = controller ?? StreamController();

  final String id;

  final NewDevice device;

  final List<int> commitment;

  final List<int>? accountOffer;

  final List<int>? opening;

  final List<int>? answer;

  final StreamController<WatchJoinResponse> controller;

  final bool over;

  JoinRequest get asked => JoinRequest(
    joinRequestId: id,
    device: device,
    joinCommitment: commitment,
    joinOpening: opening ?? const <int>[],
    joinAnswer: answer ?? const <int>[],
  );

  FakeJoin offered(List<int> accountOffer) => FakeJoin(
    id: id,
    device: device,
    commitment: commitment,
    accountOffer: accountOffer,
    opening: opening,
    answer: answer,
    over: over,
    controller: controller,
  );

  FakeJoin opened(List<int> opening, List<int> answer) => FakeJoin(
    id: id,
    device: device,
    commitment: commitment,
    accountOffer: accountOffer,
    opening: opening,
    answer: answer,
    over: over,
    controller: controller,
  );

  FakeJoin ended() => FakeJoin(
    id: id,
    device: device,
    commitment: commitment,
    accountOffer: accountOffer,
    opening: opening,
    answer: answer,
    over: true,
    controller: controller,
  );

  FakeJoin watchedAgain() => FakeJoin(
    id: id,
    device: device,
    commitment: commitment,
    accountOffer: accountOffer,
    opening: opening,
    answer: answer,
    over: over,
  );

  Future<void> close() => controller.close();
}
