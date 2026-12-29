import Foundation

struct PublicSuffixes {
  private let rules: Set<Substring>

  init(_ listed: String) {
    rules = Set(listed.split(separator: "\n"))
  }

  static func bundled(in bundle: Bundle) -> PublicSuffixes? {
    bundle.url(forResource: "public-suffixes", withExtension: "txt")
      .flatMap { try? String(contentsOf: $0, encoding: .utf8) }
      .map(PublicSuffixes.init)
  }

  func registrable(_ host: String) -> String? {
    let labels = host.split(separator: ".", omittingEmptySubsequences: false)
    let suffix = suffixLength(labels)
    return labels.count > suffix ? Self.from(labels, labels.count - suffix - 1) : nil
  }

  private func suffixLength(_ labels: [Substring]) -> Int {
    for at in labels.indices {
      if rules.contains(Substring("!" + Self.from(labels, at))) {
        return labels.count - at - 1
      }
      if rules.contains(Substring(Self.from(labels, at)))
        || (at + 1 < labels.count && rules.contains(Substring("*." + Self.from(labels, at + 1))))
      {
        return labels.count - at
      }
    }
    return 1
  }

  private static func from(_ labels: [Substring], _ at: Int) -> String {
    labels[at...].joined(separator: ".")
  }
}

struct Site: Codable, Equatable {
  let host: String
  let exact: Bool

  func covers(_ page: String, by suffixes: PublicSuffixes) -> Bool {
    if host == page {
      return true
    }
    guard !exact, !Host.isNumeric(host), !Host.isNumeric(page),
      let own = suffixes.registrable(host)
    else {
      return false
    }
    return own == suffixes.registrable(page)
  }
}

enum Host {
  static func ofEntry(_ address: String) -> String? {
    let (scheme, host) = read(address)
    guard let host, scheme != nil || host.contains(".") else { return nil }
    return host
  }

  static func ofPage(_ address: String) -> String? {
    let (scheme, host) = read(address)
    return scheme == "https" ? host : nil
  }

  static func isNumeric(_ host: String) -> Bool {
    let last = host.split(separator: ".", omittingEmptySubsequences: false).last ?? ""
    return !last.isEmpty && last.utf8.allSatisfy(isDigit)
  }

  private static func read(_ address: String) -> (scheme: String?, host: String?) {
    let trimmed = address.trimmingCharacters(in: .whitespacesAndNewlines)
    guard trimmed.utf8.allSatisfy({ $0 < 0x80 }), !trimmed.contains(where: \.isNewline) else {
      return (nil, nil)
    }
    var rest = Substring(trimmed.lowercased())
    var scheme: String?
    for known in ["https", "http"] where rest.hasPrefix(known + "://") {
      scheme = known
      rest = rest.dropFirst(known.count + 3)
      break
    }
    let authority = rest.prefix { !"/?#".contains($0) }
    let parts = authority.split(separator: ":", maxSplits: 1, omittingEmptySubsequences: false)
    if parts.count == 2, parts[1].utf8.count > 5 || !parts[1].utf8.allSatisfy(isDigit) {
      return (scheme, nil)
    }
    return (scheme, parts.first.flatMap(sound))
  }

  private static func sound(_ written: Substring) -> String? {
    let host = written.hasSuffix(".") ? written.dropLast() : written
    let labels = host.split(separator: ".", omittingEmptySubsequences: false)
    let isSound =
      isNumeric(String(host))
      ? labels.count == 4 && labels.allSatisfy(isByte)
      : labels.allSatisfy(isLabel)
    return isSound && host.utf8.count <= 253 ? String(host) : nil
  }

  private static func isLabel(_ label: Substring) -> Bool {
    (1...63).contains(label.utf8.count)
      && !label.hasPrefix("-") && !label.hasSuffix("-")
      && label.utf8.allSatisfy {
        isDigit($0) || (UInt8(ascii: "a")...UInt8(ascii: "z")).contains($0)
          || $0 == UInt8(ascii: "-")
      }
  }

  private static func isByte(_ label: Substring) -> Bool {
    guard label.utf8.count <= 3, label.utf8.allSatisfy(isDigit), let value = Int(label) else {
      return false
    }
    return value <= 255 && String(value) == label
  }

  private static func isDigit(_ unit: UInt8) -> Bool {
    (UInt8(ascii: "0")...UInt8(ascii: "9")).contains(unit)
  }
}
