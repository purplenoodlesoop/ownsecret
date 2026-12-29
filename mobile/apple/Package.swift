// swift-tools-version: 5.9
import PackageDescription

let package = Package(
  name: "Fill",
  platforms: [.macOS(.v14), .iOS(.v17)],
  targets: [
    .target(name: "Fill"),
    .testTarget(name: "FillTests", dependencies: ["Fill"]),
  ]
)
