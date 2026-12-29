#if os(iOS)
  import AuthenticationServices

  @available(iOS 26.2, *)
  extension ProviderViewController {
    override func performWithoutUserInteractionIfPossible(
      savePasswordRequest request: ASSavePasswordRequest
    ) {
      Task { await save(request) }
    }

    override func prepareInterface(for request: ASSavePasswordRequest) {
      Task { await save(request) }
    }

    private func save(_ request: ASSavePasswordRequest) async {
      let place = Place([request.serviceIdentifier])
      let host: String? = if case .site(let hosts) = place { hosts.first } else { nil }
      let app: App? = if case .app(let app) = place { app } else { nil }
      guard let vault = Vault.shared(), host != nil || app != nil,
        await wants(request, at: host)
      else {
        end(.failed)
        return
      }
      do {
        try vault.save(
          Arrival(
            id: Purpose.arrival.name(), place: place.said, username: request.credential.user,
            password: request.credential.password, host: host, app: app,
            picked: vault.keys.readPicks().filter { $0.app == app?.id }.map(\.entryId)))
        await extensionContext.completeSavePasswordRequest()
      } catch {
        end(.failed)
      }
    }

    private func wants(_ request: ASSavePasswordRequest, at host: String?) async -> Bool {
      switch request.event {
      case .userInitiated: return true
      case .formDidDisappear:
        guard let host, let suffixes = PublicSuffixes.bundled(in: .main) else { return false }
        return await !Suggestions.knows(request.credential.user, at: host, suffixes: suffixes)
      default: return false
      }
    }
  }
#endif
