import AuthenticationServices
import CryptoKit
import XCTest

@testable import Fill

final class PlacesTests: XCTestCase {
  private let hers = Login(
    id: "hers", name: "Mail", username: "ann", password: "swordfish",
    sites: [Site(host: "example.org", exact: false)])

  private let app = App(id: "ABCDE12345.org.example.app", name: "Example")

  private func service(_ identifier: String, _ type: ASCredentialServiceIdentifier.IdentifierType)
    -> ASCredentialServiceIdentifier
  {
    ASCredentialServiceIdentifier(identifier: identifier, type: type)
  }

  func testWhatTheSystemSaysOfAPlace() {
    XCTAssertEqual(Place([]), .unknown)
    XCTAssertEqual(Place([service("http://example.org/", .URL)]), .insecure)
    XCTAssertEqual(Place([service("https://example.org/a", .URL)]), .site(["example.org"]))
    XCTAssertEqual(
      Place([service("m.example.org", .domain), service("example.com", .domain)]),
      .site(["m.example.org", "example.com"]))
    XCTAssertEqual(Place([service("not a host", .domain)]), .insecure)
    if #available(macOS 26.2, *) {
      XCTAssertEqual(
        Place([
          ASCredentialServiceIdentifier(identifier: app.id, type: .app, displayName: app.name)
        ]), .app(app))
    }
  }

  func testAnAppIsOfferedOnlyWhatWasPickedForIt() throws {
    let suffixes = try Shared.suffixes()
    let pick = Pick(app: app.id, name: app.name, entryId: hers.id)
    let another = Place.app(App(id: "ABCDE12345.org.example.other", name: "Example"))
    XCTAssertTrue(Place.site(["example.org"]).offers(hers, suffixes: suffixes, picks: []))
    XCTAssertFalse(Place.app(app).offers(hers, suffixes: suffixes, picks: []))
    XCTAssertTrue(Place.app(app).offers(hers, suffixes: suffixes, picks: [pick]))
    XCTAssertFalse(another.offers(hers, suffixes: suffixes, picks: [pick]))
    XCTAssertFalse(Place.unknown.offers(hers, suffixes: suffixes, picks: [pick]))
    XCTAssertFalse(Place.insecure.offers(hers, suffixes: suffixes, picks: [pick]))
  }

  func testWhatIsSealedOpensUnderItsOwnKeyAndName() throws {
    let key = SymmetricKey(size: .bits256)
    let name = Purpose.copy.name()
    let sealed = try Sealed.seal([hers], as: name, with: key)
    XCTAssertNil(sealed.range(of: Data("swordfish".utf8)))
    XCTAssertNil(sealed.range(of: Data("example.org".utf8)))
    XCTAssertEqual(try Sealed.open([Login].self, from: sealed, as: name, with: key), [hers])
    XCTAssertThrowsError(
      try Sealed.open([Login].self, from: sealed, as: Purpose.copy.name(), with: key))
    XCTAssertThrowsError(
      try Sealed.open(
        [Login].self, from: sealed, as: name, with: SymmetricKey(size: .bits256)))
  }

  func testTheAppsWordsAreReadAsItWritesThem() throws {
    let written = """
      [{"id":"hers","name":"Mail","username":"ann","password":"swordfish",\
      "sites":[{"host":"example.org","exact":false}]}]
      """
    XCTAssertEqual(try JSONDecoder().decode([Login].self, from: Data(written.utf8)), [hers])
  }

  func testTheLastWrittenCopyIsTheOneRead() throws {
    let folder = FileManager.default.temporaryDirectory.appending(path: UUID().uuidString)
    defer { try? FileManager.default.removeItem(at: folder) }
    let shelf = Shelf(folder: folder)
    let later = Purpose.copy.name(at: Date(timeIntervalSinceNow: 1))
    try shelf.write(Data([2]), as: later)
    try shelf.write(Data([1]), as: Purpose.copy.name())
    try shelf.write(Data([3]), as: Purpose.arrival.name(at: .distantFuture))
    XCTAssertEqual(shelf.names(.copy).count, 2)
    XCTAssertEqual(shelf.names(.copy).last, later)
  }
}
