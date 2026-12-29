import Foundation

struct Login: Codable, Equatable, Identifiable {
  let id: String
  let name: String
  let username: String
  let password: String
  let sites: [Site]

  var title: String {
    name.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty ? "Unnamed" : name
  }

  func answers(_ query: String) -> Bool {
    let needle = query.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()
    return needle.isEmpty
      || ([name, username] + sites.map(\.host)).contains { $0.lowercased().contains(needle) }
  }
}

struct Arrival: Codable, Equatable {
  let id: String
  let place: String
  let username: String
  let password: String
  let host: String?
  let app: App?
  var picked: [String] = []
}

struct App: Codable, Equatable {
  let id: String
  let name: String
}

struct Pick: Codable, Equatable {
  let app: String
  let name: String
  let entryId: String
}

enum Place: Equatable {
  case site([String])
  case insecure
  case app(App)
  case unknown

  var said: String {
    switch self {
    case .site(let hosts): return hosts.first ?? ""
    case .insecure: return "this page"
    case .app(let app): return app.name
    case .unknown: return "this app"
    }
  }

  func offers(_ login: Login, suffixes: PublicSuffixes, picks: [Pick]) -> Bool {
    switch self {
    case .site(let hosts):
      return login.sites.contains { site in hosts.contains { site.covers($0, by: suffixes) } }
    case .app(let app):
      return picks.contains(where: { $0.app == app.id && $0.entryId == login.id })
    case .insecure, .unknown:
      return false
    }
  }
}
