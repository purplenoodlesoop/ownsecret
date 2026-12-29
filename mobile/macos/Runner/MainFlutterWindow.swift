import Cocoa
import FlutterMacOS

class MainFlutterWindow: NSWindow {
  override func awakeFromNib() {
    let flutterViewController = FlutterViewController()
    let windowFrame = self.frame
    self.contentViewController = flutterViewController
    self.setFrame(windowFrame, display: true)

    RegisterGeneratedPlugins(registry: flutterViewController)
    FillChannel.register(with: flutterViewController.engine.binaryMessenger)
    LatticeChannel.open(on: flutterViewController.engine.binaryMessenger)

    super.awakeFromNib()
  }
}
