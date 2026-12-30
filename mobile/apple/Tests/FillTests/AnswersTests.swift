import XCTest

@testable import Fill

final class AnswersTests: XCTestCase {
  private let logins = [
    Login(
      id: "wide", name: "Mail", username: "ann", password: "swordfish",
      sites: [Site(host: "mail.example.org", exact: false)]),
    Login(
      id: "exact", name: "Desk", username: "ann.desk", password: "marlin",
      sites: [Site(host: "desk.example.org", exact: true)]),
    Login(
      id: "nameless", name: "Router", username: "", password: "herring",
      sites: [Site(host: "example.org", exact: false)]),
    Login(
      id: "hosted", name: "Page", username: "bob", password: "perch",
      sites: [Site(host: "bob.github.io", exact: false)]),
  ]

  private let work = Login(
    id: "work", name: "Work", username: "ann", password: "halibut",
    sites: [Site(host: "work.example.org", exact: true)])

  private func answers(
    among more: [Login] = [], opening: @escaping @Sendable () throws -> Void = {}
  ) throws -> Answers {
    let suffixes = try Shared.suffixes()
    let logins = logins + more
    let names = Named.all(in: logins, suffixes: suffixes)
    return Answers(
      suffixes: suffixes, names: { names },
      logins: { _ in
        try opening()
        return logins
      })
  }

  func testOnlyWhatBelongsToThePageIsNamedAndNothingIsUnlocked() async throws {
    let answers = try answers { XCTFail("unlocked") }
    for (page, offered) in [
      ("https://login.example.org:8443", ["wide"]),
      ("https://desk.example.org", ["wide", "exact"]),
      ("https://sub.desk.example.org", ["wide"]),
      ("https://bob.github.io", ["hosted"]),
      ("https://eve.github.io", []), ("https://example.com", []),
      ("http://login.example.org", []), ("login.example.org", []), ("", []),
    ] {
      let answered = await answers.answer(Asked(page: page))
      XCTAssertEqual(answered.offers.map(\.id), offered, page)
      XCTAssertNil(answered.login, page)
    }
  }

  func testThePickedPasswordIsGivenOnlyWhereItsEntryBelongs() async throws {
    let answers = try answers()
    let given = await answers.answer(Asked(page: "https://example.org", pick: "wide"))
    XCTAssertEqual(given, Answered(login: Filled(username: "ann", password: "swordfish")))
    for (page, pick) in [
      ("https://example.com", "wide"), ("http://example.org", "wide"),
      ("https://example.org", "exact"), ("https://example.org", "nameless"),
      ("https://eve.github.io", "hosted"), ("https://example.org", "nobody"),
    ] {
      let refused = await answers.answer(Asked(page: page, pick: pick))
      XCTAssertEqual(refused, Answered(), "\(pick) on \(page)")
    }
  }

  func testARefusedUnlockingGivesNothing() async throws {
    let answers = try answers { throw FillFailure.refused }
    let refused = await answers.answer(Asked(page: "https://example.org", pick: "wide"))
    XCTAssertEqual(refused, Answered())
  }

  func testNamesHoldNoMoreThanTheDomainAndTheUserName() throws {
    let names = Named.all(in: logins, suffixes: try Shared.suffixes())
    XCTAssertEqual(names.first?.site, Site(host: "example.org", exact: false))
    let written = String(decoding: try JSONEncoder().encode(names), as: UTF8.self)
    for secret in ["swordfish", "Mail", "mail.example.org", "nameless"] {
      XCTAssertFalse(written.contains(secret), secret)
    }
  }

  func testANameIsKeptOnlyWhileAnotherEntryHasTheUserNameOnTheSite() throws {
    let suffixes = try Shared.suffixes()
    let elsewhere = Login(
      id: "elsewhere", name: "Shop", username: "ann", password: "cod",
      sites: [Site(host: "example.com", exact: false)])
    let names = { (logins: [Login]) in
      Named.all(in: logins, suffixes: suffixes).filter { $0.name != nil }.map(\.name)
    }
    XCTAssertEqual(names(logins + [work, elsewhere]), ["Mail", "Work"])
    XCTAssertEqual(names(logins + [elsewhere]), [])
  }

  func testAnOfferIsNamedOnlyOnAPageWithAnotherOfItsUserName() async throws {
    let answers = try answers(among: [work])
    let both = await answers.answer(Asked(page: "https://work.example.org"))
    XCTAssertEqual(
      both.offers,
      [
        Offer(id: "wide", username: "ann", name: "Mail"),
        Offer(id: "work", username: "ann", name: "Work"),
      ])
    let one = await answers.answer(Asked(page: "https://mail.example.org"))
    XCTAssertEqual(one.offers, [Offer(id: "wide", username: "ann")])
    let sent = String(decoding: try JSONEncoder().encode(one), as: UTF8.self)
    XCTAssertFalse(sent.contains("name\":null") || sent.contains("Mail"), sent)
  }
}
