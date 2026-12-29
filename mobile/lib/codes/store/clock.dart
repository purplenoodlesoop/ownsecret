import "package:caffeine/caffeine.dart";

final clock = Store<DateTime Function()>.accum((_) => DateTime.now);
