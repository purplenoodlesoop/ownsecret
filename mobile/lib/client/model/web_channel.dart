import "package:grpc/grpc.dart";
// The package exports no dialling of a socket on its own.
// ignore: implementation_imports
import "package:grpc/src/client/http2_connection.dart";
import "package:ownsecret/client/model/web_line.dart";

final class WebChannel extends ClientTransportConnectorChannel {
  WebChannel({required String host, required int port, super.options})
    : super(WebConnector(SocketTransportConnector(host, port, options)));
}
