import "dart:async";
import "dart:convert";

import "package:grpc/grpc.dart";
import "package:ownsecret/cipher/model/bytes.dart";
import "package:ownsecret/client/model/client.dart";
import "package:ownsecret/client/model/prover.dart";
import "package:ownsecret/gen/ownsecret/v1/common.pb.dart" as contract;

final class ProvenCalls extends ClientInterceptor {
  ProvenCalls(this.prover, this.serverName, this.nameNow, this.lost);

  static const metadataKey = "ownsecret-device-proof-bin";

  static contract.CallProof? proofOf(String? header) {
    if (header == null) {
      return null;
    }
    try {
      return contract.CallProof.fromBuffer(base64Decode(header));
    } on Object catch (_) {
      return null;
    }
  }

  final Prover prover;

  final Future<Bytes> serverName;

  final Future<Bytes> Function() nameNow;

  final void Function() lost;

  @override
  ResponseFuture<R> interceptUnary<Q, R>(
    ClientMethod<Q, R> method,
    Q request,
    CallOptions options,
    ClientUnaryInvoker<Q, R> invoker,
  ) {
    final body = Bytes.of(method.requestSerializer(request));
    final within = OwnSecretClient.within(body.length);
    final asked = options.timeout;
    return _watching(
      invoker(
        method,
        request,
        options
            .mergedWith(_proving(method.path, Future.value(body)))
            .mergedWith(
              CallOptions(
                timeout: asked != null && asked > within ? asked : within,
              ),
            ),
      ),
    );
  }

  @override
  ResponseStream<R> interceptStreaming<Q, R>(
    ClientMethod<Q, R> method,
    Stream<Q> requests,
    CallOptions options,
    ClientStreamingInvoker<Q, R> invoker,
  ) {
    final relayed = StreamController<Q>();
    final first = Completer<Bytes>();
    requests.listen(
      (request) {
        if (!first.isCompleted) {
          first.complete(Bytes.of(method.requestSerializer(request)));
        }
        relayed.add(request);
      },
      onError: relayed.addError,
      onDone: () {
        if (!first.isCompleted) {
          first.complete(Bytes.of(const []));
        }
        relayed.close().ignore();
      },
      cancelOnError: true,
    );
    return _watching(
      invoker(
        method,
        relayed.stream,
        options.mergedWith(_proving(method.path, first.future)),
      ),
    );
  }

  CallOptions _proving(String method, Future<Bytes> body) =>
      CallOptions(providers: [(metadata, _) => _prove(metadata, method, body)]);

  Future<void> _prove(
    Map<String, String> metadata,
    String method,
    Future<Bytes> body,
  ) async {
    final Bytes named;
    try {
      named = await serverName;
    } on Object {
      lost();
      rethrow;
    }
    final proof = await prover.proofFor(named, method, await body);
    metadata[ProvenCalls.metadataKey] = base64Encode(proof.writeToBuffer());
  }

  Future<void> _asking() async {
    if (!await _isStillNamed()) {
      lost();
    }
  }

  Future<bool> _isStillNamed() async {
    try {
      return await nameNow() == await serverName;
    } on Object catch (_) {
      return false;
    }
  }

  T _watching<T extends Response>(T answering) {
    unawaited(
      answering.trailers.then((trailers) {
        if (trailers["grpc-status"] == "${StatusCode.aborted}") {
          unawaited(_asking());
        }
      }, onError: (Object _) {}),
    );
    return answering;
  }
}
