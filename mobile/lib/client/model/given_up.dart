import "dart:async";

import "package:grpc/grpc.dart";

extension GivenUp<T> on ResponseStream<T> {
  Stream<T> get endingWithItsListener {
    late final StreamSubscription<T> heard;
    late final StreamController<T> told;
    told = StreamController(
      onListen: () =>
          heard = listen(told.add, onError: told.addError, onDone: told.close),
      onPause: () => heard.pause(),
      onResume: () => heard.resume(),
      onCancel: () async {
        await heard.cancel();
        await cancel();
      },
    );
    return told.stream;
  }
}
