import Foundation

struct Asked: Codable, Equatable {
  let page: String
  var pick: String?
}

struct Answered: Codable, Equatable {
  var offers: [Offer] = []
  var login: Filled?
}

struct Offer: Codable, Equatable {
  let id: String
  let username: String
  var name: String?
}

struct Filled: Codable, Equatable {
  let username: String
  let password: String
}

struct Answers: Sendable {
  let suffixes: PublicSuffixes

  let names: @Sendable () -> [Named]

  let logins: @Sendable (_ reason: String) async throws -> [Login]

  func answer(_ asked: Asked) async -> Answered {
    guard let host = Host.ofPage(asked.page) else { return Answered() }
    guard let pick = asked.pick else { return Answered(offers: offers(on: host)) }
    guard offers(on: host).contains(where: { $0.id == pick }) else { return Answered() }
    return Answered(login: await login(pick, on: host))
  }

  private func offers(on host: String) -> [Offer] {
    let here = names().filter { $0.site.covers(host, by: suffixes) }
    let entries = Dictionary(grouping: here, by: \.username).mapValues { Set($0.map(\.id)) }
    return here.map { named in
      let isShared = entries[named.username, default: []].count > 1
      return Offer(id: named.id, username: named.username, name: isShared ? named.name : nil)
    }.reduce(into: []) { offered, offer in
      if !offered.contains(offer) {
        offered.append(offer)
      }
    }
  }

  private func login(_ id: String, on host: String) async -> Filled? {
    let place = Place.site([host])
    let opened = try? await logins("fill in a password for \(place.said)")
    return opened?
      .first { $0.id == id && place.offers($0, suffixes: suffixes, picks: []) }
      .map { Filled(username: $0.username, password: $0.password) }
  }
}

extension Answers {
  static func shared(in bundle: Bundle = .main) -> Answers? {
    guard let vault = Vault.shared(in: bundle), let suffixes = PublicSuffixes.bundled(in: bundle)
    else {
      return nil
    }
    return Answers(
      suffixes: suffixes, names: { vault.names }, logins: { try await vault.logins(saying: $0) })
  }
}
