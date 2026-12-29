import CryptoKit
import Foundation

/// ML-KEM-768 and ML-DSA-65 of the system. Keys come and go as the app keeps
/// them, as seeds. `nil` is for whatever is no key, no ciphertext or no
/// signature.
@available(iOS 26.0, macOS 26.0, *)
enum Lattice {
  static func answer(_ method: String, _ given: [Data]) -> Data? {
    switch (method, given.count) {
    case ("kemKey", 1): return try? kem(given[0]).publicKey.rawRepresentation
    case ("encapsulate", 1): return encapsulated(given[0])
    case ("decapsulate", 2):
      return try? kem(given[0]).decapsulate(given[1]).withUnsafeBytes { Data($0) }
    case ("signingKey", 1): return try? signing(given[0]).publicKey.rawRepresentation
    case ("sign", 2): return try? signing(given[0]).signature(for: given[1])
    case ("verify", 3): return isSigned(given[0], given[1], given[2]) ? Data() : nil
    default: return nil
    }
  }

  private static func kem(_ seed: Data) throws -> MLKEM768.PrivateKey {
    try MLKEM768.PrivateKey(seedRepresentation: seed, publicKey: nil)
  }

  private static func signing(_ seed: Data) throws -> MLDSA65.PrivateKey {
    try MLDSA65.PrivateKey(seedRepresentation: seed, publicKey: nil)
  }

  private static func encapsulated(_ key: Data) -> Data? {
    guard let made = try? MLKEM768.PublicKey(rawRepresentation: key).encapsulate() else {
      return nil
    }
    return made.encapsulated + made.sharedSecret.withUnsafeBytes { Data($0) }
  }

  private static func isSigned(_ key: Data, _ message: Data, _ signature: Data) -> Bool {
    guard let known = try? MLDSA65.PublicKey(rawRepresentation: key) else { return false }
    return known.isValidSignature(signature, for: message)
  }
}
