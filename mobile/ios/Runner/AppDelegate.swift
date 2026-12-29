import Flutter
import UIKit

@main
@objc class AppDelegate: FlutterAppDelegate, FlutterImplicitEngineDelegate {
  private let cover = SnapshotCover()

  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    cover.watch()
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  func didInitializeImplicitFlutterEngine(_ engineBridge: FlutterImplicitEngineBridge) {
    GeneratedPluginRegistrant.register(with: engineBridge.pluginRegistry)
    FillChannel.register(with: engineBridge.applicationRegistrar.messenger())
    LatticeChannel.open(on: engineBridge.applicationRegistrar.messenger())
  }
}

final class SnapshotCover: NSObject {
  private var covers: [UIView] = []

  func watch() {
    let centre = NotificationCenter.default
    centre.addObserver(
      self,
      selector: #selector(hide(_:)),
      name: UIScene.didEnterBackgroundNotification,
      object: nil)
    centre.addObserver(
      self,
      selector: #selector(reveal),
      name: UIScene.willEnterForegroundNotification,
      object: nil)
  }

  @objc private func hide(_ notification: Notification) {
    guard let scene = notification.object as? UIWindowScene else { return }
    covers.append(contentsOf: scene.windows.map(Self.covered))
  }

  @objc private func reveal() {
    covers.forEach { $0.removeFromSuperview() }
    covers = []
  }

  private static func covered(_ window: UIWindow) -> UIView {
    let cover = UIView(frame: window.bounds)
    cover.backgroundColor = .black
    cover.isUserInteractionEnabled = false
    cover.autoresizingMask = [.flexibleWidth, .flexibleHeight]
    window.addSubview(cover)
    return cover
  }
}
