import AuthenticationServices

@available(iOS 17.0, macOS 14.0, *)
extension Place {
  init(_ services: [ASCredentialServiceIdentifier]) {
    let hosts = services.compactMap(Self.host)
    let app = services.lazy.compactMap(Self.app).first
    if !hosts.isEmpty {
      self = .site(hosts)
    } else if let app {
      self = .app(app)
    } else {
      self = services.isEmpty ? .unknown : .insecure
    }
  }

  private static func host(_ service: ASCredentialServiceIdentifier) -> String? {
    switch service.type {
    case .URL: return Host.ofPage(service.identifier)
    case .domain: return Host.ofEntry("https://" + service.identifier)
    default: return nil
    }
  }

  private static func app(_ service: ASCredentialServiceIdentifier) -> App? {
    guard #available(iOS 26.2, macOS 26.2, *), service.type == .app else { return nil }
    return App(id: service.identifier, name: service.displayName ?? service.identifier)
  }
}
