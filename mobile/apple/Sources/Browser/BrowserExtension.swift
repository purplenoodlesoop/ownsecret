import ExtensionFoundation
import Foundation
import XPC

@main
struct BrowserExtension: AppExtension {
  private let desk = Desk()

  var configuration: some AppExtensionConfiguration {
    let desk = desk
    return ConnectionHandler(onSessionRequest: { request in
      request.accept { (message: XPCReceivedMessage) -> (any Encodable)? in
        guard Desk.isBrowser(message), let asked = try? message.decode(as: Asked.self) else {
          return Answered()
        }
        return message.handoffReply(to: .global(qos: .userInitiated)) {
          Task { message.reply(await desk.answer(asked)) }
        }
      }
    })
  }
}

actor Desk {
  private static let browser = Bundle.main.object(forInfoDictionaryKey: "FillBrowser") as? String

  private var unlocking = false

  static func isBrowser(_ message: XPCReceivedMessage) -> Bool {
    guard let browser, !browser.isEmpty else { return false }
    return message.senderSatisfies(.isFromSameTeam(andMatchesSigningIdentifier: browser))
  }

  func answer(_ asked: Asked) async -> Answered {
    guard let answers = Answers.shared() else { return Answered() }
    guard asked.pick != nil else { return await answers.answer(asked) }
    guard !unlocking else { return Answered() }
    unlocking = true
    defer { unlocking = false }
    return await answers.answer(asked)
  }
}
