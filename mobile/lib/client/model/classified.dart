import "package:grpc/grpc.dart";
import "package:ownsecret/client/model/call_failure.dart";
import "package:ownsecret/session/model/reach.dart";

extension Classified on GrpcError {
  bool get isTransportFailure =>
      code == StatusCode.unavailable || code == StatusCode.unknown;

  bool get isUnanswered =>
      isTransportFailure || code == StatusCode.deadlineExceeded;

  bool get isRejection => code == StatusCode.unauthenticated;

  bool get isRefusal => code == StatusCode.permissionDenied;

  bool get isLasting =>
      code == StatusCode.alreadyExists || code == StatusCode.invalidArgument;

  bool get isAnotherServer => code == StatusCode.aborted;

  bool get worthAnotherTry => isTransportFailure || isAnotherServer;

  Reach get reached => isUnanswered || isAnotherServer
      ? const Reach.unreachable(CallFailure.unreachableReason)
      : isRejection
      ? const Reach.unrecognised(CallFailure.unrecognisedReason)
      : isRefusal
      ? Reach.unrecognised(message ?? CallFailure.unrecognisedReason)
      : Reach.unreachable(message ?? CallFailure.refusedReason);
}
