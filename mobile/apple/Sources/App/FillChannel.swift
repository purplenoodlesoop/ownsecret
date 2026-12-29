import AuthenticationServices
import Foundation
import LocalAuthentication

#if os(iOS)
  import Flutter
#else
  import FlutterMacOS
#endif

final class FillChannel {
  private let vault = Vault.shared()

  static func register(with messenger: FlutterBinaryMessenger) {
    let held = FillChannel()
    FlutterMethodChannel(name: "ownsecret/fill", binaryMessenger: messenger)
      .setMethodCallHandler { call, result in
        Task { @MainActor in
          do {
            result(try await held.answer(call.method, call.arguments))
          } catch let failure as FillFailure {
            result(FlutterError(code: "fill", message: failure.said, details: nil))
          } catch {
            result(FlutterError(code: "fill", message: nil, details: nil))
          }
        }
      }
  }

  @MainActor
  private func answer(_ method: String, _ given: Any?) async throws -> Any? {
    guard #available(iOS 17.0, macOS 14.0, *), let vault, vault.keys.reachable, Self.hasLock else {
      return method == "state" ? "unavailable" : method == "waiting" ? 0 : nil
    }
    switch method {
    case "state": return await state(vault)
    case "turnOn": try await turnOn()
    case "keep": try await keep(vault, given)
    case "wipe":
      vault.wipe()
      await Suggestions.removeAll()
    case "waiting": return vault.waiting
    case "arrivals":
      return try Self.written(
        try await vault.arrivals(saying: "show the passwords saved on this device"))
    case "settled": try settle(vault, given)
    case "picks": return try Self.written(vault.keys.readPicks())
    case "forget": try await forget(vault, given)
    default: return FlutterMethodNotImplemented
    }
    return nil
  }

  private static var hasLock: Bool {
    LAContext().canEvaluatePolicy(.deviceOwnerAuthentication, error: nil)
  }

  @available(iOS 17.0, macOS 14.0, *)
  private func state(_ vault: Vault) async -> String {
    guard await Suggestions.areOn else {
      vault.dropCopy()
      return "off"
    }
    return vault.holdsCopy ? "on" : "empty"
  }

  @available(iOS 17.0, macOS 14.0, *)
  @MainActor
  private func turnOn() async throws {
    if #available(iOS 18.0, macOS 15.0, *) {
      if await !Suggestions.areOn {
        _ = await ASSettingsHelper.requestToTurnOnCredentialProviderExtension()
        return
      }
    }
    try await ASSettingsHelper.openCredentialProviderAppSettings()
  }

  @available(iOS 17.0, macOS 14.0, *)
  private func keep(_ vault: Vault, _ given: Any?) async throws {
    let logins = try JSONDecoder().decode([Login].self, from: Data((given as? String ?? "").utf8))
    try vault.keep(logins)
    try await suggest(vault, logins)
    #if os(macOS)
      try nameForBrowsers(vault, logins)
    #endif
  }

  #if os(macOS)
    private func nameForBrowsers(_ vault: Vault, _ logins: [Login]) throws {
      guard let suffixes = Self.suffixes else { throw FillFailure.unreadable }
      try vault.keys.keepNames(Named.all(in: logins, suffixes: suffixes))
    }
  #endif

  @available(iOS 17.0, macOS 14.0, *)
  private func suggest(_ vault: Vault, _ logins: [Login]) async throws {
    guard let suffixes = Self.suffixes else { throw FillFailure.unreadable }
    try await Suggestions.replace(
      with: logins, picks: vault.keys.readPicks(), suffixes: suffixes)
  }

  private func settle(_ vault: Vault, _ given: Any?) throws {
    guard let given = given as? [String: String], let arrival = given["arrival"] else { return }
    vault.settle(arrival)
    if let app = given["app"], let name = given["name"], let entryId = given["entryId"] {
      try vault.keys.remember(Pick(app: app, name: name, entryId: entryId))
      vault.dropCopy()
    }
  }

  @available(iOS 17.0, macOS 14.0, *)
  private func forget(_ vault: Vault, _ given: Any?) async throws {
    guard let given = given as? [String: String] else { return }
    let left = vault.keys.readPicks().filter {
      $0.app != given["app"] || $0.entryId != given["entryId"]
    }
    try vault.keys.keepPicks(left)
    vault.dropCopy()
  }

  private static let suffixes = PublicSuffixes.bundled(in: .main)

  private static func written<Value: Encodable>(_ value: Value) throws -> String {
    String(decoding: try JSONEncoder().encode(value), as: UTF8.self)
  }
}
