import "package:grpc/grpc_or_grpcweb.dart";
import "package:ownsecret/app/foregrounds.dart";

final class SteadyChannel extends GrpcOrGrpcWebClientChannel {
  SteadyChannel({
    required super.host,
    required super.port,
    required this.foregrounds,
  }) : super.toSingleEndpoint(transportSecure: true);

  final Foregrounds foregrounds;
}
