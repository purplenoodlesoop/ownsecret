import "package:caffeine/caffeine.dart";
import "package:flutter/material.dart";
import "package:flutter_caffeine/flutter_caffeine.dart";
import "package:flutter_test/flutter_test.dart";
import "package:ownsecret/app/widget/app_frame.dart";
import "package:ownsecret/app/widget/root_screen.dart";

import "fake/harness.dart";

extension ScreenApp on Scope {
  Widget get app => Caffeine(
    scopeFactory: (_) => this,
    child: MaterialApp(
      home: const RootScreen(),
      builder: (context, child) =>
          AppFrame(child: child ?? const SizedBox.shrink()),
    ),
  );

  Widget holding(Widget screen) => Caffeine(
    scopeFactory: (_) => this,
    child: MaterialApp(home: screen),
  );
}

extension ScreenFrames on WidgetTester {
  Future<void> frames() async {
    for (final _ in Iterable<int>.generate(15)) {
      await pump(const Duration(milliseconds: 20));
    }
  }

  Future<void> closeApp(Harness harness) async {
    await pumpWidget(const SizedBox.shrink());
    await runAsync(harness.stop);
    await frames();
  }
}
