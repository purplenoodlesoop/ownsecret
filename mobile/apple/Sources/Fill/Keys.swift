import CryptoKit
import Foundation
import LocalAuthentication
import Security

struct Keys {
  let group: String

  private static let service = "ownsecret.fill"

  private static let picks = "picks"

  private static let names = "names"

  var reachable: Bool {
    let probe = item("probe").merging([
      kSecValueData: Data([1]),
      kSecAttrAccessible: kSecAttrAccessibleWhenUnlockedThisDeviceOnly,
    ]) { $1 }
    let status = SecItemAdd(probe as CFDictionary, nil)
    SecItemDelete(item("probe") as CFDictionary)
    return status == errSecSuccess || status == errSecDuplicateItem
  }

  func keep(_ key: SymmetricKey, as name: String) throws {
    let bytes = key.withUnsafeBytes { Data($0) }
    let added = item(name).merging([
      kSecValueData: bytes,
      kSecAttrAccessControl: try Self.control(),
    ]) { $1 }
    try Self.succeed(SecItemAdd(added as CFDictionary, nil))
  }

  static func unlocked(_ reason: String) async throws -> LAContext {
    let context = LAContext()
    do {
      #if targetEnvironment(simulator)
        _ = try await context.evaluatePolicy(.deviceOwnerAuthentication, localizedReason: reason)
      #else
        _ = try await context.evaluateAccessControl(
          control(), operation: .useItem, localizedReason: reason)
      #endif
    } catch {
      throw FillFailure.refused
    }
    return context
  }

  func read(_ name: String, with context: LAContext) async throws -> SymmetricKey {
    nonisolated(unsafe) let asked =
      item(name).merging([
        kSecReturnData: true,
        kSecUseAuthenticationContext: context,
      ]) { $1 } as CFDictionary
    return try await withCheckedThrowingContinuation { answered in
      DispatchQueue.global(qos: .userInitiated).async {
        var found: CFTypeRef?
        let status = SecItemCopyMatching(asked, &found)
        switch (status, found as? Data) {
        case (errSecSuccess, let bytes?):
          answered.resume(returning: SymmetricKey(data: bytes))
        case (errSecItemNotFound, _):
          answered.resume(throwing: FillFailure.unreadable)
        default:
          answered.resume(throwing: FillFailure.refused)
        }
      }
    }
  }

  func forget(_ name: String) {
    SecItemDelete(item(name) as CFDictionary)
  }

  func forgetAll() {
    SecItemDelete(base as CFDictionary)
  }

  func readPicks() -> [Pick] { readAll(Self.picks) }

  func readNames() -> [Named] { readAll(Self.names) }

  func remember(_ pick: Pick) throws {
    let held = readPicks()
    if !held.contains(pick) {
      try keepPicks(held + [pick])
    }
  }

  func keepPicks(_ picks: [Pick]) throws { try keepAll(picks, as: Self.picks) }

  func keepNames(_ names: [Named]) throws { try keepAll(names, as: Self.names) }

  func forgetNames() { forget(Self.names) }

  private func readAll<Value: Decodable>(_ name: String) -> [Value] {
    let asked = item(name).merging([kSecReturnData: true]) { $1 }
    var found: CFTypeRef?
    guard SecItemCopyMatching(asked as CFDictionary, &found) == errSecSuccess,
      let held = found as? Data
    else {
      return []
    }
    return (try? JSONDecoder().decode([Value].self, from: held)) ?? []
  }

  private func keepAll<Value: Encodable>(_ values: [Value], as name: String) throws {
    forget(name)
    let added = item(name).merging([
      kSecValueData: try JSONEncoder().encode(values),
      kSecAttrAccessible: kSecAttrAccessibleWhenUnlockedThisDeviceOnly,
    ]) { $1 }
    try Self.succeed(SecItemAdd(added as CFDictionary, nil))
  }

  private var base: [CFString: Any] {
    [
      kSecClass: kSecClassGenericPassword,
      kSecAttrService: Self.service,
      kSecAttrAccessGroup: group,
      kSecUseDataProtectionKeychain: true,
    ]
  }

  private func item(_ name: String) -> [CFString: Any] {
    base.merging([kSecAttrAccount: name]) { $1 }
  }

  private static func control() throws -> SecAccessControl {
    guard
      let control = SecAccessControlCreateWithFlags(
        nil, kSecAttrAccessibleWhenPasscodeSetThisDeviceOnly,
        [.biometryCurrentSet, .or, .devicePasscode], nil)
    else {
      throw FillFailure.store(errSecParam)
    }
    return control
  }

  private static func succeed(_ status: OSStatus) throws {
    if status != errSecSuccess {
      throw FillFailure.store(status)
    }
  }
}
