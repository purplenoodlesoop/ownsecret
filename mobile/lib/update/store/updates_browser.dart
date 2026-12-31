import "package:caffeine/caffeine.dart";

final updateReady = Store<bool>.accum((_) => false);

final updates = <StoreOverride>{};

void receiveUpdate() {}
