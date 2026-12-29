import "dart:math";

import "package:caffeine/caffeine.dart";

final randomness = Store<Random>.accum((_) => Random.secure());
