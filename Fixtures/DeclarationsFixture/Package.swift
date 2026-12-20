// swift-tools-version: 6.0
import PackageDescription

let package = Package(
  name: "DeclarationsFixture",
  targets: [
    .target(name: "Shapes"),
    .target(name: "Drawing", dependencies: ["Shapes"]),
    .target(name: "Umbrella", dependencies: ["Shapes", "Drawing"]),
  ]
)
