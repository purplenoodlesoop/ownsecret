import CryptoKit
import Foundation
import LocalAuthentication

struct Vault {
  let keys: Keys
  let shelf: Shelf

  static func shared(in bundle: Bundle = .main) -> Vault? {
    guard let group = bundle.object(forInfoDictionaryKey: "FillKeychainGroup") as? String,
      let shared = bundle.object(forInfoDictionaryKey: "FillAppGroup") as? String,
      let folder = FileManager.default.containerURL(forSecurityApplicationGroupIdentifier: shared)
    else {
      return nil
    }
    return Vault(
      keys: Keys(group: group),
      shelf: Shelf(folder: folder.appendingPathComponent("fill", isDirectory: true)))
  }

  var holdsCopy: Bool { !shelf.names(.copy).isEmpty }

  var waiting: Int { shelf.names(.arrival).count }

  var names: [Named] { holdsCopy ? keys.readNames() : [] }

  func keep(_ logins: [Login]) throws {
    let before = shelf.names(.copy)
    try put(logins, as: Purpose.copy.name())
    before.forEach(drop)
  }

  func logins(saying reason: String) async throws -> [Login] {
    guard let name = shelf.names(.copy).last else { throw FillFailure.nothingKept }
    return try await take([Login].self, name, with: Keys.unlocked(reason))
  }

  func save(_ arrival: Arrival) throws {
    try put(arrival, as: arrival.id)
  }

  func arrivals(saying reason: String) async throws -> [Arrival] {
    let context = try await Keys.unlocked(reason)
    var opened: [Arrival] = []
    for name in shelf.names(.arrival) {
      do {
        opened.append(try await take(Arrival.self, name, with: context))
      } catch FillFailure.unreadable {
        drop(name)
      }
    }
    return opened
  }

  func settle(_ arrival: String) {
    if Purpose.arrival.names(arrival) {
      drop(arrival)
    }
  }

  func dropCopy() {
    shelf.names(.copy).forEach(drop)
    keys.forgetNames()
  }

  func wipe() {
    Purpose.allCases.flatMap(shelf.names).forEach(drop)
    keys.forgetAll()
  }

  private func put<Value: Encodable>(_ value: Value, as name: String) throws {
    let key = SymmetricKey(size: .bits256)
    let sealed = try Sealed.seal(value, as: name, with: key)
    try keys.keep(key, as: name)
    do {
      try shelf.write(sealed, as: name)
    } catch {
      keys.forget(name)
      throw error
    }
  }

  private func take<Value: Decodable>(_ type: Value.Type, _ name: String, with context: LAContext)
    async throws -> Value
  {
    let sealed = try shelf.read(name)
    let key = try await keys.read(name, with: context)
    return try Sealed.open(type, from: sealed, as: name, with: key)
  }

  private func drop(_ name: String) {
    shelf.remove(name)
    keys.forget(name)
  }
}
