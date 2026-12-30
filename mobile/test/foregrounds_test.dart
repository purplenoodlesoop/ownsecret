import "package:flutter/foundation.dart";
import "package:flutter/services.dart";
import "package:flutter/widgets.dart";
import "package:flutter_test/flutter_test.dart";
import "package:ownsecret/app/foregrounds.dart";

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  final opened = DateTime.utc(2026);

  const minute = Duration(minutes: 1);

  Future<List<Duration>> awayFor(List<(AppLifecycleState, Duration)> states) =>
      PlatformForegrounds.absences(
        Stream.fromIterable([
          for (final (state, at) in states) (state, opened.add(at)),
        ]),
      ).toList();

  Future<void> platformSays(AppLifecycleState state) =>
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .handlePlatformMessage(
            SystemChannels.lifecycle.name,
            SystemChannels.lifecycle.codec.encodeMessage(state.toString()),
            (_) {},
          );

  group("what counts as the user leaving and coming back", () {
    test("opening the app is no return, having been nowhere", () async {
      expect(
        await awayFor([(AppLifecycleState.resumed, Duration.zero)]),
        isEmpty,
      );
    });

    test("working elsewhere and coming back is an absence", () async {
      expect(
        await awayFor([
          (AppLifecycleState.resumed, Duration.zero),
          (AppLifecycleState.inactive, minute),
          (AppLifecycleState.resumed, minute * 4),
        ]),
        [minute * 3],
      );
    });

    test("a window shown and hidden behind another app is not", () async {
      expect(
        await awayFor([
          (AppLifecycleState.resumed, Duration.zero),
          (AppLifecycleState.inactive, minute),
          (AppLifecycleState.hidden, minute * 2),
          (AppLifecycleState.inactive, minute * 3),
          (AppLifecycleState.hidden, minute * 4),
          (AppLifecycleState.inactive, minute * 5),
        ]),
        isEmpty,
      );
    });

    test("and the return after it is measured from when they left", () async {
      expect(
        await awayFor([
          (AppLifecycleState.resumed, Duration.zero),
          (AppLifecycleState.inactive, minute),
          (AppLifecycleState.hidden, minute * 2),
          (AppLifecycleState.inactive, minute * 3),
          (AppLifecycleState.resumed, minute * 6),
        ]),
        [minute * 5],
      );
    });

    test("a phone put away and picked up again is one absence", () async {
      expect(
        await awayFor([
          (AppLifecycleState.resumed, Duration.zero),
          (AppLifecycleState.inactive, minute),
          (AppLifecycleState.hidden, minute),
          (AppLifecycleState.paused, minute),
          (AppLifecycleState.hidden, minute * 3),
          (AppLifecycleState.inactive, minute * 3),
          (AppLifecycleState.resumed, minute * 3),
        ]),
        [minute * 2],
      );
    });

    test("leaving and returning twice over is two absences", () async {
      expect(
        await awayFor([
          (AppLifecycleState.resumed, Duration.zero),
          (AppLifecycleState.inactive, minute),
          (AppLifecycleState.resumed, minute * 2),
          (AppLifecycleState.inactive, minute * 3),
          (AppLifecycleState.resumed, minute * 8),
        ]),
        [minute, minute * 5],
      );
    });

    test("a detached engine left behind is an absence like any", () async {
      expect(
        await awayFor([
          (AppLifecycleState.resumed, Duration.zero),
          (AppLifecycleState.inactive, minute),
          (AppLifecycleState.hidden, minute),
          (AppLifecycleState.paused, minute),
          (AppLifecycleState.detached, minute * 2),
          (AppLifecycleState.resumed, minute * 7),
        ]),
        [minute * 6],
      );
    });
  });

  group("what the platform is listened to for", () {
    test("the states the binding reports, and nothing else", () async {
      final foregrounds = PlatformForegrounds();
      final seen = <Duration>[];
      final reading = foregrounds.resumed.listen(seen.add);

      await platformSays(AppLifecycleState.resumed);
      await platformSays(AppLifecycleState.hidden);
      await platformSays(AppLifecycleState.inactive);
      await pumpEventQueue();
      expect(seen, isEmpty);

      await platformSays(AppLifecycleState.resumed);
      await pumpEventQueue();
      expect(seen, hasLength(1));

      await reading.cancel();
      await foregrounds.close();
    });

    test("a phone puts the app away, and no desktop does", () async {
      for (final (platform, times) in [
        (TargetPlatform.android, 1),
        (TargetPlatform.macOS, 0),
      ]) {
        debugDefaultTargetPlatformOverride = platform;
        await platformSays(AppLifecycleState.resumed);
        final foregrounds = PlatformForegrounds();
        final left = <void>[];
        final reading = foregrounds.left.listen(left.add);
        await platformSays(AppLifecycleState.inactive);
        expect(foregrounds.isHidden, isFalse);
        await platformSays(AppLifecycleState.hidden);
        await pumpEventQueue();
        expect(left, hasLength(times));
        expect(foregrounds.isHidden, isTrue);
        expect(foregrounds.isResting, times == 1);
        await reading.cancel();
        await foregrounds.close();
      }
      debugDefaultTargetPlatformOverride = null;
    });
  });
}
