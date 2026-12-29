import "package:caffeine/caffeine.dart";
import "package:flutter/material.dart";
import "package:flutter_caffeine/flutter_caffeine.dart";
import "package:ownsecret/app/store/router.dart";
import "package:ownsecret/app/theme.dart";
import "package:ownsecret/app/widget/app_frame.dart";
import "package:ownsecret/update/store/calm.dart";
import "package:ownsecret/update/store/updates.dart";

class OwnSecretApp extends StatelessWidget {
  const OwnSecretApp({super.key});

  @override
  Widget build(BuildContext context) => Caffeine(
    scopeFactory: (_) => Scope(overrides: updates),
    child: const _Routed(),
  );
}

class _Routed extends StatelessWidget {
  const _Routed();

  @override
  Widget build(BuildContext context) {
    context
      ..state(beingChanged)
      ..state(updateReady);
    return MaterialApp.router(
      title: "OwnSecret",
      theme: Appearance.light.theme,
      darkTheme: Appearance.dark.theme,
      routerConfig: context.state(router).config(includePrefixMatches: true),
      builder: (context, child) =>
          AppFrame(child: child ?? const SizedBox.shrink()),
    );
  }
}
