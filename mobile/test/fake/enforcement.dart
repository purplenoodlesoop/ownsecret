import "package:ownsecret/session/model/store_enforcement.dart";
import "package:ownsecret/unlock/model/frames.dart";

enum StoreAsking {
  never,
  firstRead,
  everyRead;

  StoreEnforcement get enforcement =>
      FixedStoreEnforcement(does: this != never, everyRead: this == everyRead);
}

final class DrawnFrames implements Frames {
  const DrawnFrames();

  @override
  Future<void> drawn() async {}
}
