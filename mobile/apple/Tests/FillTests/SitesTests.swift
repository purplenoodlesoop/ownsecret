import XCTest

@testable import Fill

final class SitesTests: XCTestCase {
  func testRegistrableDomains() throws {
    let suffixes = try Shared.suffixes()
    for line in try Shared.vectors("fill-domains.txt") {
      let host = try XCTUnwrap(Host.ofEntry("https://" + line[0]), line[0])
      let found = Host.isNumeric(host) ? nil : suffixes.registrable(host)
      XCTAssertEqual(found ?? "-", line[1], line[0])
    }
  }

  func testWhereAnEntryIsOffered() throws {
    let suffixes = try Shared.suffixes()
    for line in try Shared.vectors("fill-sites.txt") {
      let site = Host.ofEntry(line[1]).map { Site(host: $0, exact: line[0] == "exact") }
      let page = Host.ofPage(line[2])
      let offered = page.flatMap { page in site?.covers(page, by: suffixes) } ?? false
      XCTAssertEqual(offered ? "yes" : "no", line[3], line.joined(separator: " "))
    }
  }
}
