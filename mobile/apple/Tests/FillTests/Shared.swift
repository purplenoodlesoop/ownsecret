import Foundation

@testable import Fill

enum Shared {
  private static let app = URL(filePath: #filePath)
    .deletingLastPathComponent().deletingLastPathComponent()
    .deletingLastPathComponent().deletingLastPathComponent()

  static func suffixes() throws -> PublicSuffixes {
    PublicSuffixes(
      try String(contentsOf: app.appending(path: "assets/public-suffixes.txt"), encoding: .utf8))
  }

  static func vectors(_ name: String) throws -> [[String]] {
    try String(contentsOf: app.appending(path: "vectors/\(name)"), encoding: .utf8)
      .split(separator: "\n")
      .filter { !$0.hasPrefix("#") }
      .map { $0.split(separator: " ").map(String.init) }
  }
}
