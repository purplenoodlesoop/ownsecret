import "package:flutter/scheduler.dart";

abstract interface class Frames {
  Future<void> drawn();
}

final class PlatformFrames implements Frames {
  const PlatformFrames();

  @override
  Future<void> drawn() => SchedulerBinding.instance.endOfFrame;
}
