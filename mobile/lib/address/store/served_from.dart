import "package:caffeine/caffeine.dart";
import "package:flutter/foundation.dart";
import "package:ownsecret/address/model/server_address.dart";

final servedFrom = Store<String>.accum((_) {
  final origin = kIsWeb ? Uri.base.origin : "";
  return ServerAddressResult.parse(origin) is ServerAddressAccepted
      ? origin
      : "";
});
