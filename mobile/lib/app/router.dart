import "package:auto_route/auto_route.dart";
import "package:flutter/material.dart";
import "package:ownsecret/app/widget/root_screen.dart";
import "package:ownsecret/devices/widget/devices_screen.dart";
import "package:ownsecret/entries/widget/entry_screen.dart";
import "package:ownsecret/entries/widget/kind_screen.dart";
import "package:ownsecret/fill/widget/filling_screen.dart";
import "package:ownsecret/phrase/widget/phrase_check_screen.dart";
import "package:ownsecret/server/widget/server_screen.dart";
import "package:ownsecret/share/widget/shares_screen.dart";
import "package:ownsecret/undo/widget/deleted_screen.dart";
import "package:ownsecret/undo/widget/history_screen.dart";
import "package:ownsecret/undo/widget/version_screen.dart";
import "package:ownsecret/you/widget/you_screen.dart";

part "router.gr.dart";

@AutoRouterConfig()
class AppRouter extends RootStackRouter {
  AppRouter({super.navigatorKey});

  bool get isPastTheRoot =>
      canPop() || hasEntries && topRoute.name != RootRoute.name;

  @override
  List<AutoRoute> get routes => [
    AutoRoute(page: RootRoute.page, initial: true),
    AutoRoute(page: YouRoute.page, path: "/you"),
    AutoRoute(page: KindRoute.page, path: "/new"),
    AutoRoute(page: DevicesRoute.page),
    AutoRoute(page: PhraseCheckRoute.page),
    AutoRoute(page: FillingRoute.page, path: "/filling"),
    AutoRoute(page: ServerRoute.page, path: "/server"),
    AutoRoute(page: EntryRoute.page, path: "/entries/:entryId"),
    AutoRoute(page: SharesRoute.page, path: "/entries/:entryId/shares"),
    AutoRoute(page: HistoryRoute.page, path: "/entries/:entryId/versions"),
    AutoRoute(
      page: VersionRoute.page,
      path: "/entries/:entryId/versions/:version",
    ),
    AutoRoute(page: DeletedRoute.page, path: "/deleted"),
  ];
}
