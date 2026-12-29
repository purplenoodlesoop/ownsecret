import Foundation

struct Shelf {
  let folder: URL

  private static let suffix = "sealed"

  func names(_ purpose: Purpose) -> [String] {
    let held = try? FileManager.default.contentsOfDirectory(
      at: folder, includingPropertiesForKeys: nil)
    return (held ?? [])
      .filter { $0.pathExtension == Self.suffix }
      .map { $0.deletingPathExtension().lastPathComponent }
      .filter(purpose.names)
      .sorted()
  }

  func read(_ name: String) throws -> Data {
    guard let held = try? Data(contentsOf: file(name)) else { throw FillFailure.unreadable }
    return held
  }

  func write(_ sealed: Data, as name: String) throws {
    var folder = folder
    try FileManager.default.createDirectory(at: folder, withIntermediateDirectories: true)
    var kept = URLResourceValues()
    kept.isExcludedFromBackup = true
    try folder.setResourceValues(kept)
    #if os(iOS)
      try sealed.write(to: file(name), options: [.atomic, .completeFileProtection])
    #else
      try sealed.write(to: file(name), options: .atomic)
    #endif
  }

  func remove(_ name: String) {
    try? FileManager.default.removeItem(at: file(name))
  }

  private func file(_ name: String) -> URL {
    folder.appendingPathComponent(name).appendingPathExtension(Self.suffix)
  }
}
