import "package:auto_route/auto_route.dart";
import "package:caffeine/caffeine.dart";
import "package:flutter/material.dart";
import "package:flutter_caffeine/flutter_caffeine.dart";
import "package:flutter_test/flutter_test.dart";
import "package:ownsecret/app/router.dart";
import "package:ownsecret/app/store/router.dart";
import "package:ownsecret/session/model/session.dart";
import "package:ownsecret/session/store/session.dart";

import "fake/entries.dart";
import "fake/harness.dart";
import "fake/screens.dart";
import "fake/sharing.dart";
import "fake/steps.dart";

void main() {
  Widget at(Scope scope, String path) => Caffeine(
    scopeFactory: (_) => scope.fork(),
    child: Builder(
      builder: (context) => MaterialApp.router(
        routerConfig: context
            .state(router)
            .config(
              includePrefixMatches: true,
              deepLinkBuilder: (_) => DeepLink.path(path),
            ),
      ),
    ),
  );

  testWidgets("an entry opened by its address has the list below it, is live, "
      "and is closed when the session ends", (tester) async {
    final harness = (await tester.runAsync(Harness.start))!;
    final (ann, id) = (await tester.runAsync(() async {
      final device = harness.device();
      await device.scope.signUpWith("ann@example.org");
      return (device, await device.saved("Mail".named("Pin", "1"), 3));
    }))!;
    await tester.pumpWidget(at(ann.scope, "/entries/$id"));
    await tester.settleUntil(
      () => find.byTooltip("Save").evaluate().isNotEmpty,
    );
    expect(ann.scope.read(router).canPop(), isTrue);
    expect(find.byTooltip("Shared with"), findsOne);

    await tester.runAsync(() async {
      harness.world.dropAll("ann@example.org");
      await ann.scope.until<Session, SessionSignedOut>(session);
    });
    await tester.settleUntil(
      () =>
          "Use the recovery phrase".drawn &&
          find.byTooltip("Shared with").evaluate().isEmpty,
    );
    expect("Use the recovery phrase".drawn, isTrue);
    expect(find.byTooltip("Shared with"), findsNothing);
    await tester.letGo(ann);
  });

  testWidgets("a shared entry opened by its address is still a shared one", (
    tester,
  ) async {
    final given = (await tester.runAsync(Sharing.start))!;
    await tester.runAsync(given.accepted);
    final his = given.his;
    expect(EntryRoute(entryId: "one", shared: true).rawQueryParams, {
      "shared": true,
    });
    await tester.pumpWidget(
      at(his.scope, "/entries/${given.entryId}?shared=true"),
    );
    await tester.settleUntil(
      () => find.byTooltip("Drop").evaluate().isNotEmpty,
    );
    expect(find.byTooltip("Drop"), findsOne);
    expect(find.byTooltip("Save"), findsNothing);
    await tester.letGo(his);
  });
}
