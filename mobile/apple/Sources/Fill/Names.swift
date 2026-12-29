import Foundation

struct Named: Codable, Equatable {
  let id: String
  let username: String
  let site: Site

  static func all(in logins: [Login], suffixes: PublicSuffixes) -> [Named] {
    logins.filter { !$0.username.isEmpty }.flatMap { login in
      login.sites.map { site in
        Named(id: login.id, username: login.username, site: site.told(by: suffixes))
      }
    }.reduce(into: []) { kept, named in
      if !kept.contains(named) {
        kept.append(named)
      }
    }
  }
}

extension Site {
  fileprivate func told(by suffixes: PublicSuffixes) -> Site {
    guard !exact, !Host.isNumeric(host), let domain = suffixes.registrable(host) else {
      return self
    }
    return Site(host: domain, exact: false)
  }
}
