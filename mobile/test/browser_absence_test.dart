import "dart:async";

import "package:flutter/widgets.dart";
import "package:flutter_test/flutter_test.dart";
import "package:ownsecret/app/model/watch.dart";

void main() {
  final opened = DateTime.utc(2026);

  const minute = Duration(minutes: 1);

  Future<List<Duration>> awayFor(List<(AppLifecycleState, Duration)> states) =>
      const Watch(unfocusedIsAway: false)
          .after(
            StreamIterator(
              Stream.fromIterable([
                for (final (state, at) in states) (state, opened.add(at)),
              ]),
            ),
          )
          .toList();

  group("what counts as leaving a browser tab", () {
    test("a tab left visible while another window is used is not", () async {
      expect(
        await awayFor([
          (AppLifecycleState.resumed, Duration.zero),
          (AppLifecycleState.inactive, minute),
          (AppLifecycleState.resumed, minute * 4),
        ]),
        isEmpty,
      );
    });

    test("a hidden tab shown again is, measured from when it hid", () async {
      expect(
        await awayFor([
          (AppLifecycleState.resumed, Duration.zero),
          (AppLifecycleState.inactive, minute),
          (AppLifecycleState.hidden, minute * 2),
          (AppLifecycleState.inactive, minute * 5),
          (AppLifecycleState.resumed, minute * 5),
        ]),
        [minute * 3],
      );
    });
  });
}
