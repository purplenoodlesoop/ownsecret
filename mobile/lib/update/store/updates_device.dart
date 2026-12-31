import "dart:io";

import "package:caffeine/caffeine.dart";
import "package:flutter/foundation.dart";
import "package:molt/molt.dart";
import "package:ownsecret/update/model/calm_installer.dart";
import "package:ownsecret/update/store/calm.dart";

final updatesOffered = Store<bool>.accum(
  (_) =>
      kReleaseMode &&
      _push.isNotEmpty &&
      (Platform.isAndroid || Platform.isMacOS),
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

void receiveUpdate() =>
    installUnseen({updateFeed.overrideWith(Store<Feed>.accum((_) => _feed))});

final updates = <StoreOverride>{
  updateFeed.overrideWith(Store<Feed>.accum((_) => _feed)),
  updateFree.overrideWith(undisturbed),
  updateInstaller.overrideWith(
    Store<Installer>.accum(
      (ctx) => CalmInstaller(
        isCalm: () => ctx.read(calm),
        wasAsked: () => ctx.read(updateAsked),
      ),
    ),
  ),
  update,
};

const _push = String.fromEnvironment("ownsecret.updates");

const _files = String.fromEnvironment("ownsecret.updateFiles");

final _app = Platform.isMacOS
    ? "codes.yakov.ownsecret"
    : "com.example.ownsecret";

final _feed = Feed(
  push: Uri.parse("$_push/listen/$_app/${Platform.operatingSystem}"),
  files: Uri.parse(_files),
);
