import CryptoKit
import Foundation

enum Purpose: String, CaseIterable {
  case copy
  case arrival

  func name(at moment: Date = Date()) -> String {
    let order = String(format: "%014lld", Int64(moment.timeIntervalSince1970 * 1000))
    return "\(rawValue)-\(order)-\(UUID().uuidString.lowercased())"
  }

  func names(_ name: String) -> Bool {
    name.hasPrefix(rawValue + "-")
  }
}

enum Sealed {
  static func seal<Value: Encodable>(_ value: Value, as name: String, with key: SymmetricKey) throws
    -> Data
  {
    let plain = try JSONEncoder().encode(value)
    guard
      let sealed = try AES.GCM.seal(plain, using: key, authenticating: bound(to: name)).combined
    else {
      throw FillFailure.unreadable
    }
    return sealed
  }

  static func open<Value: Decodable>(
    _ type: Value.Type, from sealed: Data, as name: String, with key: SymmetricKey
  ) throws -> Value {
    do {
      let box = try AES.GCM.SealedBox(combined: sealed)
      let plain = try AES.GCM.open(box, using: key, authenticating: bound(to: name))
      return try JSONDecoder().decode(type, from: plain)
    } catch {
      throw FillFailure.unreadable
    }
  }

  private static func bound(to name: String) -> Data {
    Data("ownsecret/v1 filling in\0\(name)".utf8)
  }
}

enum FillFailure: Error, Equatable {
  case nothingKept
  case refused
  case unreadable
  case store(Int32)

  var said: String {
    switch self {
    case .nothingKept:
      return "Open OwnSecret once: it has not left anything to fill in on this device."
    case .refused:
      return "OwnSecret stays locked until this device's own unlocking is given."
    case .unreadable:
      return "What this device keeps for filling in does not open. Open OwnSecret to write it anew."
    case .store(let status):
      return "This device's keychain refused OwnSecret (\(status))."
    }
  }
}
