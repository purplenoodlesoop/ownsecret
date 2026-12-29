import "package:caffeine/caffeine.dart";
import "package:flutter/foundation.dart";
import "package:ownsecret/session/model/store_enforcement.dart";
import "package:ownsecret/unlock/store/credential.dart";

final storeEnforcement = Store<StoreEnforcement>.accum(
  (ctx) => kIsWeb
      ? const FixedStoreEnforcement(does: true, everyRead: true)
      : PlatformStoreEnforcement(
          credential: ctx.read(platformCredential),
          release: PlatformDeviceRelease(),
        ),
);
