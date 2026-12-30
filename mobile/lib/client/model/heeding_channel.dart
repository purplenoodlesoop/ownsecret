import "package:grpc/grpc.dart";
import "package:grpc/grpc_connection_interface.dart";

final class HeedingChannel extends ClientChannelBase {
  HeedingChannel(this._next);

  final ClientChannelBase _next;

  @override
  ClientCall<Q, R> createCall<Q, R>(
    ClientMethod<Q, R> method,
    Stream<Q> requests,
    CallOptions options,
  ) {
    late final ClientCall<Q, R> call;
    void heed(Map<String, String> _, String _) {
      if (call.isCancelled) {
        throw const GrpcError.cancelled("Given up before it was sent.");
      }
    }

    return call = _next.createCall(
      method,
      requests,
      options.mergedWith(CallOptions(providers: [heed])),
    );
  }

  @override
  ClientConnection createConnection() => _next.createConnection();

  @override
  Future<void> shutdown() => _next.shutdown();

  @override
  Future<void> terminate() => _next.terminate();
}
