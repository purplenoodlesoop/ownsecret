import "package:caffeine/caffeine.dart";
import "package:flutter/foundation.dart";
import "package:ownsecret/unlock/model/platform_credential.dart";

final platformCredential = Store<PlatformCredential>.accum(
  (_) => kIsWeb ? const NoPlatformCredential() : LocalPlatformCredential(),
);
