import AuthenticationServices

@available(iOS 17.0, macOS 14.0, *)
@MainActor
final class ProviderModel: ObservableObject {
  enum Stage: Equatable {
    case locked
    case offering([Login])
    case picking([Login])
    case nothing(String)
    case refused(String)
  }

  @Published private(set) var stage = Stage.locked

  let place: Place

  private let vault: Vault?

  private let suffixes: PublicSuffixes?

  private let filled: (Login) -> Void

  init(
    place: Place, vault: Vault? = .shared(), suffixes: PublicSuffixes? = .bundled(in: .main),
    filled: @escaping (Login) -> Void
  ) {
    self.place = place
    self.vault = vault
    self.suffixes = suffixes
    self.filled = filled
  }

  func unlock() async {
    if place == .insecure {
      stage = .nothing("This page is not served over https, so nothing is filled in on it.")
      return
    }
    guard let vault, let suffixes else {
      stage = .refused(FillFailure.nothingKept.said)
      return
    }
    do {
      let logins = try await vault.logins(saying: "fill in a password for \(place.said)")
      stage = Self.stage(of: logins, at: place, suffixes: suffixes, picks: vault.keys.readPicks())
    } catch let failure as FillFailure {
      stage = .refused(failure.said)
    } catch {
      stage = .refused(FillFailure.refused.said)
    }
  }

  func pick(_ login: Login) {
    if case .app(let app) = place, let vault {
      let pick = Pick(app: app.id, name: app.name, entryId: login.id)
      try? vault.keys.remember(pick)
    }
    filled(login)
  }

  func fill(_ login: Login) {
    filled(login)
  }

  static func stage(
    of logins: [Login], at place: Place, suffixes: PublicSuffixes, picks: [Pick]
  ) -> Stage {
    let offered = logins.filter { place.offers($0, suffixes: suffixes, picks: picks) }
    if !offered.isEmpty {
      return .offering(offered)
    }
    switch place {
    case .site, .insecure:
      return .nothing(
        "No entry belongs to \(place.said). An entry is offered on the site its website field names."
      )
    case .app, .unknown:
      return logins.isEmpty ? .nothing("No entry holds a password.") : .picking(logins)
    }
  }
}
