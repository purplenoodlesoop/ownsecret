import AuthenticationServices
import SwiftUI

@available(iOS 17.0, macOS 14.0, *)
@objc(ProviderViewController)
final class ProviderViewController: ASCredentialProviderViewController {
  private var onceShown: (@MainActor () async -> Void)?

  override func prepareCredentialList(for serviceIdentifiers: [ASCredentialServiceIdentifier]) {
    show(at: Place(serviceIdentifiers))
  }

  override func provideCredentialWithoutUserInteraction(for request: any ASCredentialRequest) {
    end(.userInteractionRequired)
  }

  override func prepareInterfaceToProvideCredential(for request: any ASCredentialRequest) {
    guard let identity = request.credentialIdentity as? ASPasswordCredentialIdentity else {
      end(.failed)
      return
    }
    onceShown = { [weak self] in await self?.provide(identity) }
    present(ProgressView())
  }

  override func prepareInterfaceForExtensionConfiguration() {
    present(
      ConfiguredScreen { [weak self] in
        self?.extensionContext.completeExtensionConfigurationRequest()
      })
  }

  private func provide(_ identity: ASPasswordCredentialIdentity) async {
    let place = Place([identity.serviceIdentifier])
    guard let vault = Vault.shared(), let suffixes = PublicSuffixes.bundled(in: .main) else {
      end(.failed)
      return
    }
    do {
      let login = try await vault.logins(saying: "fill in a password for \(place.said)")
        .first { $0.id == identity.recordIdentifier }
      guard let login,
        place.offers(login, suffixes: suffixes, picks: vault.keys.readPicks())
      else {
        end(.credentialIdentityNotFound)
        return
      }
      fill(login)
    } catch FillFailure.refused {
      end(.userCanceled)
    } catch {
      end(.failed)
    }
  }

  private func show(at place: Place) {
    let model = ProviderModel(place: place) { [weak self] login in self?.fill(login) }
    onceShown = { await model.unlock() }
    present(ProviderScreen(model: model) { [weak self] in self?.end(.userCanceled) })
  }

  private func shown() {
    guard let next = onceShown else { return }
    onceShown = nil
    Task { await next() }
  }

  private func fill(_ login: Login) {
    extensionContext.completeRequest(
      withSelectedCredential: ASPasswordCredential(user: login.username, password: login.password))
  }

  func end(_ code: ASExtensionError.Code) {
    extensionContext.cancelRequest(withError: ASExtensionError(code))
  }

  private func present(_ screen: some View) {
    #if os(iOS)
      let host = UIHostingController(rootView: screen)
    #else
      let host = NSHostingController(rootView: screen)
    #endif
    children.forEach {
      $0.view.removeFromSuperview()
      $0.removeFromParent()
    }
    addChild(host)
    view.addSubview(host.view)
    host.view.translatesAutoresizingMaskIntoConstraints = false
    NSLayoutConstraint.activate([
      host.view.topAnchor.constraint(equalTo: view.topAnchor),
      host.view.bottomAnchor.constraint(equalTo: view.bottomAnchor),
      host.view.leadingAnchor.constraint(equalTo: view.leadingAnchor),
      host.view.trailingAnchor.constraint(equalTo: view.trailingAnchor),
    ])
    #if os(iOS)
      host.didMove(toParent: self)
    #endif
  }

  #if os(iOS)
    override func viewDidAppear(_ animated: Bool) {
      super.viewDidAppear(animated)
      shown()
    }
  #else
    override func loadView() {
      view = NSView(frame: NSRect(x: 0, y: 0, width: 420, height: 420))
    }

    override func viewDidAppear() {
      super.viewDidAppear()
      shown()
    }
  #endif
}

@available(iOS 17.0, macOS 14.0, *)
private struct ConfiguredScreen: View {
  let done: () -> Void

  var body: some View {
    VStack(spacing: 16) {
      Text("Open OwnSecret once, so that it can leave what it fills in on this device.")
        .multilineTextAlignment(.center)
      Button("Done", action: done).buttonStyle(.borderedProminent)
    }
    .padding(24)
    .frame(maxWidth: .infinity, maxHeight: .infinity)
  }
}
