import "package:caffeine/caffeine.dart";
import "package:ownsecret/unlock/model/frames.dart";

final frames = Store<Frames>.accum((_) => const PlatformFrames());
