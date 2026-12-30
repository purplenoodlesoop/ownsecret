import "package:grpc/grpc_or_grpcweb.dart";

final class WebChannel extends GrpcOrGrpcWebClientChannel {
  WebChannel({required super.host, required super.port})
    : super.toSingleEndpoint(transportSecure: true);
}
