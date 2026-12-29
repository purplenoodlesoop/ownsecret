import "package:fast_immutable_collections/fast_immutable_collections.dart";
import "package:freezed_annotation/freezed_annotation.dart";
import "package:ownsecret/gen/ownsecret/v1/common.pb.dart";

part "approvals.freezed.dart";

@freezed
abstract class Asking with _$Asking {
  const factory Asking({required JoinRequest request, required String code}) =
      _Asking;
}

@freezed
abstract class Approvals with _$Approvals {
  const Approvals._();

  const factory Approvals({
    @Default(IListConst<Asking>([])) IList<Asking> waiting,
    String? error,
  }) = _Approvals;

  Approvals withWaiting(Asking asking) => Approvals(
    waiting:
        waiting.any(
          (held) => held.request.joinRequestId == asking.request.joinRequestId,
        )
        ? waiting
        : waiting.add(asking),
  );

  Approvals without(String joinRequestId) => Approvals(
    waiting: waiting
        .where((held) => held.request.joinRequestId != joinRequestId)
        .toIList(),
  );

  Approvals refusedWith(String reason) =>
      Approvals(waiting: waiting, error: reason);
}

@freezed
sealed class JoinAnswer with _$JoinAnswer {
  const factory JoinAnswer.approved(JoinRequest request) = JoinApproval;

  const factory JoinAnswer.refused(JoinRequest request) = JoinRefusal;
}
