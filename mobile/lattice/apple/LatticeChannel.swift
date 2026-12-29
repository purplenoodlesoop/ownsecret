import Foundation

#if os(iOS)
  import Flutter
#else
  import FlutterMacOS
#endif

/// Hands the app the system's own lattice cryptography, where the system has it.
enum LatticeChannel {
  static func open(on messenger: FlutterBinaryMessenger) {
    let channel = FlutterMethodChannel(name: "ownsecret/lattice", binaryMessenger: messenger)
    channel.setMethodCallHandler { call, answer in
      guard #available(iOS 26.0, macOS 26.0, *) else {
        answer(call.method == "isThere" ? false : FlutterMethodNotImplemented)
        return
      }
      if call.method == "isThere" {
        answer(true)
        return
      }
      let given = (call.arguments as? [FlutterStandardTypedData] ?? []).map(\.data)
      answer(Lattice.answer(call.method, given).map(FlutterStandardTypedData.init(bytes:)))
    }
  }
}
