import Foundation

struct Named: Codable, Equatable {
  let id: String
  let username: String
  let site: Site
  var name: String?

  static func all(in logins: [Login], suffixes: PublicSuffixes) -> [Named] {
    let told = logins.filter { !$0.username.isEmpty }.flatMap { login in
      login.sites.map { site in
        Named(id: login.id, username: login.username, site: site.told(by: suffixes))
      }
    }.reduce(into: [Named]()) { kept, named in
      if !kept.contains(named) {
        kept.append(named)
      }
    }
    let names = Dictionary(logins.map { ($0.id, $0.name) }, uniquingKeysWith: { first, _ in first })
    let near = Dictionary(grouping: told) { $0.neighbourhood(by: suffixes) }
    return told.map { named in
      let isShared = (near[named.neighbourhood(by: suffixes)] ?? []).contains {
        $0.id != named.id && $0.site.meets(named.site, by: suffixes)
      }
      return isShared ? named.called(names[named.id]) : named
    }
  }

  private func neighbourhood(by suffixes: PublicSuffixes) -> [String] {
    [username, suffixes.registrable(site.host) ?? site.host]
  }

  private func called(_ name: String?) -> Named {
    let isEmpty = name?.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty ?? true
    return Named(id: id, username: username, site: site, name: isEmpty ? nil : name)
  }
}

extension Site {
  fileprivate func meets(_ other: Site, by suffixes: PublicSuffixes) -> Bool {
    covers(other.host, by: suffixes) || other.covers(host, by: suffixes)
  }

  fileprivate func told(by suffixes: PublicSuffixes) -> Site {
    guard !exact, !Host.isNumeric(host), let domain = suffixes.registrable(host) else {
      return self
    }
    return Site(host: domain, exact: false)
  }
}
