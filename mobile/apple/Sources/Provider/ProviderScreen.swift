import SwiftUI

@available(iOS 17.0, macOS 14.0, *)
struct ProviderScreen: View {
  @ObservedObject var model: ProviderModel

  let cancelled: () -> Void

  var body: some View {
    NavigationStack {
      content
        .navigationTitle(model.place == .unknown ? "OwnSecret" : model.place.said)
        .toolbar {
          ToolbarItem(placement: .cancellationAction) {
            Button("Cancel", action: cancelled)
          }
        }
    }
    .tint(Color(red: 0xB0 / 255, green: 0x26 / 255, blue: 1))
    #if os(macOS)
      .frame(minWidth: 380, minHeight: 320)
    #endif
  }

  @ViewBuilder private var content: some View {
    switch model.stage {
    case .locked:
      ProgressView().frame(maxWidth: .infinity, maxHeight: .infinity)
    case .offering(let logins):
      List(logins) { login in
        LoginRow(login: login) { model.fill(login) }
      }
    case .picking(let logins):
      Picking(place: model.place, logins: logins, picked: model.pick)
    case .nothing(let said):
      Said(said: said)
    case .refused(let said):
      Said(said: said) { Task { await model.unlock() } }
    }
  }
}

@available(iOS 17.0, macOS 14.0, *)
private struct Picking: View {
  let place: Place

  let logins: [Login]

  let picked: (Login) -> Void

  @State private var query = ""

  var body: some View {
    List {
      Section {
        ForEach(logins.filter { $0.answers(query) }) { login in
          LoginRow(login: login) { picked(login) }
        }
      } header: {
        Text(warning).textCase(nil)
      }
    }
    .searchable(text: $query)
  }

  private var warning: String {
    let doubt =
      "Nothing proves which site \(place.said) belongs to. Pick an entry only if you trust it."
    guard case .app = place else { return doubt }
    return doubt + " Your pick is remembered on this device."
  }
}

@available(iOS 17.0, macOS 14.0, *)
private struct LoginRow: View {
  let login: Login

  let chosen: () -> Void

  var body: some View {
    Button(action: chosen) {
      VStack(alignment: .leading, spacing: 2) {
        Text(login.title)
        if !login.username.isEmpty {
          Text(login.username).font(.subheadline).foregroundStyle(.secondary)
        }
      }
      .frame(maxWidth: .infinity, alignment: .leading)
      .contentShape(Rectangle())
    }
    .buttonStyle(.plain)
  }
}

@available(iOS 17.0, macOS 14.0, *)
private struct Said: View {
  let said: String

  var again: (() -> Void)?

  var body: some View {
    VStack(spacing: 16) {
      Text(said).multilineTextAlignment(.center)
      if let again {
        Button("Unlock", action: again).buttonStyle(.borderedProminent)
      }
    }
    .padding(24)
    .frame(maxWidth: .infinity, maxHeight: .infinity)
  }
}
