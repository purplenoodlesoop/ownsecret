import Foundation

/// Holds the system's lattice cryptography to vectors/, whose folder is the one
/// argument: `nix run .#apple-lattice`.
@main
struct Check {
  static func main() throws {
    guard #available(macOS 26.0, *) else {
      print("This Mac's system has no ML-KEM and no ML-DSA of its own.")
      exit(1)
    }
    let folder = URL(fileURLWithPath: CommandLine.arguments[1])
    let kem = try lines(folder, "ml-kem-768").compactMap(holdsKem)
    let signing = try lines(folder, "ml-dsa-65").compactMap(holdsSigning)
    let wrong = (kem + signing).filter { !$0 }.count
    print("\(kem.count + signing.count) cases, \(wrong) wrong")
    exit(wrong == 0 && !kem.isEmpty && !signing.isEmpty ? 0 : 1)
  }

  @available(macOS 26.0, *)
  static func holdsKem(_ line: [String]) -> Bool? {
    let fields = line.dropFirst().map(bytes)
    switch line[0] {
    case "key":
      guard let made = Lattice.answer("encapsulate", [fields[1]]),
        let opened = Lattice.answer("decapsulate", [fields[0], made.prefix(1088)])
      else { return false }
      return Lattice.answer("kemKey", [fields[0]]) == fields[1] && opened == made.suffix(32)
    case "open": return Lattice.answer("decapsulate", [fields[0], fields[1]]) == fields[2]
    case "no-key": return Lattice.answer("encapsulate", [fields[0]]) == nil
    default: return nil
    }
  }

  @available(macOS 26.0, *)
  static func holdsSigning(_ line: [String]) -> Bool? {
    switch line[0] {
    case "key":
      let (seed, key, message) = (bytes(line[1]), bytes(line[2]), Data("a message".utf8))
      guard let made = Lattice.answer("sign", [seed, message]) else { return false }
      return Lattice.answer("signingKey", [seed]) == key
        && Lattice.answer("verify", [key, message, made]) != nil
        && Lattice.answer("verify", [key, Data("another".utf8), made]) == nil
    case "verify" where line[4] == "-":
      let given = [line[2], line[3], line[5]].map(bytes)
      return (Lattice.answer("verify", given) != nil) == (line[1] == "yes")
    default: return nil
    }
  }

  static func lines(_ folder: URL, _ name: String) throws -> [[String]] {
    try String(contentsOf: folder.appendingPathComponent("\(name).txt"), encoding: .utf8)
      .split(separator: "\n")
      .filter { !$0.hasPrefix("#") }
      .map { $0.split(separator: " ").map(String.init) }
  }

  static func bytes(_ field: String) -> Data {
    guard field != "-" else { return Data() }
    let digits = Array(field.utf8)
    return Data(
      stride(from: 0, to: digits.count, by: 2).map {
        UInt8(String(decoding: digits[$0..<$0 + 2], as: UTF8.self), radix: 16)!
      })
  }
}
