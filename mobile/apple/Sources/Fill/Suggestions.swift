import AuthenticationServices

@available(iOS 17.0, macOS 14.0, *)
enum Suggestions {
  static var areOn: Bool {
    get async { await ASCredentialIdentityStore.shared.state().isEnabled }
  }

  static func replace(with logins: [Login], picks: [Pick], suffixes: PublicSuffixes) async throws {
    let identities: [any ASCredentialIdentity] = logins.flatMap { login in
      login.username.isEmpty
        ? [] : services(of: login, picks: picks, suffixes: suffixes).map { identity(login, $0) }
    }
    try await ASCredentialIdentityStore.shared.replaceCredentialIdentities(identities)
  }

  static func removeAll() async {
    try? await ASCredentialIdentityStore.shared.removeAllCredentialIdentities()
  }

  static func knows(_ username: String, at host: String, suffixes: PublicSuffixes) async -> Bool {
    guard #available(iOS 17.4, macOS 14.4, *) else { return false }
    let service = ASCredentialServiceIdentifier(
      identifier: suffixes.registrable(host) ?? host, type: .domain)
    return await ASCredentialIdentityStore.shared
      .credentialIdentities(forService: service, credentialIdentityTypes: .password)
      .contains { $0.user == username }
  }

  private static func services(of login: Login, picks: [Pick], suffixes: PublicSuffixes)
    -> [ASCredentialServiceIdentifier]
  {
    let hosts = Set(
      login.sites.filter { !$0.exact }.map { suffixes.registrable($0.host) ?? $0.host })
    let domains = hosts.sorted().map {
      ASCredentialServiceIdentifier(identifier: $0, type: .domain)
    }
    guard #available(iOS 26.2, macOS 26.2, *) else { return domains }
    return domains
      + picks.filter { $0.entryId == login.id }.map {
        ASCredentialServiceIdentifier(identifier: $0.app, type: .app)
      }
  }

  private static func identity(_ login: Login, _ service: ASCredentialServiceIdentifier)
    -> any ASCredentialIdentity
  {
    ASPasswordCredentialIdentity(
      serviceIdentifier: service, user: login.username, recordIdentifier: login.id)
  }
}
