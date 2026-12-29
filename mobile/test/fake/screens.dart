import "package:caffeine/caffeine.dart";
import "package:flutter/material.dart";
import "package:flutter_caffeine/flutter_caffeine.dart";
import "package:flutter_test/flutter_test.dart";
import "package:ownsecret/client/model/client.dart";

import "harness.dart";

extension Screens on WidgetTester {
  static final callLadder = Duration(
    milliseconds:
        OwnSecretClient.firstBackoff.inMilliseconds *
        ((1 << (OwnSecretClient.callAttempts - 1)) - 1),
  );

  Future<void> open(Scope scope, Widget screen) async {
    await pumpWidget(_Opening(scope: scope, screen: screen));
    await tap(find.text("open"));
    await pumpAndSettle();
  }

  Future<void> settleUntil(bool Function() ready) => _settling(ready, 1000);

  Future<void> letGo(Device device) async {
    await pumpWidget(const SizedBox.shrink());
    await turning(callLadder.inMilliseconds ~/ 10 + 20);
    device.scope.dispose();
    await turning(10);
  }

  Future<void> turning(int turns) async {
    if (turns <= 0) {
      return;
    }
    await runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 10)),
    );
    await pump();
    await turning(turns - 1);
  }

  Future<void> _settling(bool Function() ready, int left) async {
    if (left <= 0 || ready()) {
      return;
    }
    await runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 10)),
    );
    await pump(const Duration(milliseconds: 10));
    await _settling(ready, left - 1);
  }
}

extension Showing on Device {
  Widget showing(Widget screen) => Caffeine(
    scopeFactory: (_) => scope.fork(),
    child: MaterialApp(home: screen),
  );
}

extension Drawn on String {
  bool get drawn => find.text(this).evaluate().isNotEmpty;
}

class _Opening extends StatelessWidget {
  const _Opening({required this.scope, required this.screen});

  final Scope scope;

  final Widget screen;

  @override
  Widget build(BuildContext context) => Caffeine(
    scopeFactory: (_) => scope.fork(),
    child: MaterialApp(
      home: Builder(
        builder: (context) => Scaffold(
          body: Center(
            child: TextButton(
              onPressed: () =>
                  Navigator.of(context)
                      .push(MaterialPageRoute<void>(builder: (_) => screen)),
              child: const Text("open"),
            ),
          ),
        ),
      ),
    ),
  );
}
