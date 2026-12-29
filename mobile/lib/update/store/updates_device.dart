import "dart:io";

import "package:caffeine/caffeine.dart";
import "package:flutter/foundation.dart";
import "package:molt/molt.dart";
import "package:ownsecret/update/model/calm_installer.dart";
import "package:ownsecret/update/store/calm.dart";

final updatesOffered = Store<bool>.accum(
  (_) => kReleaseMode && (Platform.isAndroid || Platform.isMacOS),
);

final updateReady = Store<bool>.derive(
  (source) => source.read(updatesOffered) && source.read(update) is Available,
);

final updateTapped = Event<void>();

final updateAsked = Store<bool>.accum((ctx) {
  ctx.on(updateTapped).set((_) => true);
  ctx.on(update).parallel((now) async* {
    if (now is Available || now is Current) {
      yield (_) => false;
    }
  });
  return false;
});

final updates = <StoreOverride>{
  updateFeed.overrideWith(Store<Feed>.accum((_) => Feed(_newest))),
  updateUnattended.overrideWith(
    Store<Future<bool> Function()>.accum(
      (ctx) =>
          () async =>
              ctx.read(calm) && await ctx.read(updateInstaller).unattended(),
    ),
  ),
  updateInstaller.overrideWith(
    Store<Installer>.accum(
      (ctx) => CalmInstaller(
        () async => ctx.read(updateAsked)
            ? ctx.read(calm)
            : await ctx.read(updateUnattended)(),
      ),
    ),
  ),
  update,
};

final _newest = Uri.parse(
  "https://github.com/purplenoodlesoop/ownsecret/releases/latest/download/"
  "update-${Platform.operatingSystem}.txt",
);
