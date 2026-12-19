import Foundation
import Testing

@testable import scip_swift

/// `--index-store-path`: indexing a monorepo from a store one of its packages' builds wrote.
@Suite("ExistingIndexStoreTests")
struct ExistingIndexStoreTests {
  @Test("a nested package's store gives paths from the root and repo-local imports")
  func nestedPackages() throws {
    let root = FileManager.default.temporaryDirectory.resolvingSymlinksInPath()
      .appendingPathComponent("scip-swift-monorepo-\(UUID().uuidString)")
    defer { try? FileManager.default.removeItem(at: root) }
    let files = [
      "libs/Core/Package.swift": """
        // swift-tools-version: 6.0
        import PackageDescription
        let package = Package(
          name: "Core", products: [.library(name: "Core", targets: ["Core"])],
          targets: [.target(name: "Core")])
        """,
      "libs/Core/Sources/Core/Order.swift": "public struct Order { public init() {} }",
      "apps/Shop/Package.swift": """
        // swift-tools-version: 6.0
        import PackageDescription
        let package = Package(
          name: "Shop", dependencies: [.package(path: "../../libs/Core")],
          targets: [.target(name: "Shop", dependencies: ["Core"])])
        """,
      "apps/Shop/Sources/Shop/Checkout.swift": "import Core\npublic func makeOrder() -> Order { Order() }",
    ]
    for (path, contents) in files {
      let file = root.appendingPathComponent(path)
      try FileManager.default.createDirectory(
        at: file.deletingLastPathComponent(), withIntermediateDirectories: true)
      try contents.write(to: file, atomically: true, encoding: .utf8)
    }
    let store = try SwiftPMBuildRunner(
      repoPath: root.appendingPathComponent("apps/Shop").path, configuration: .debug,
      scratchPath: root.appendingPathComponent(".build").path
    ).produceIndexStore().indexStorePath

    let index = try IndexCommand.indexOneRepo(
      repoPath: root.path, output: nil, buildTool: nil, configuration: .debug, scheme: nil,
      cacheDir: nil, indexOnly: false, indexStorePath: store, symbolVersion: "")

    let shop = try #require(index.documents.first)
    #expect(
      index.documents.map(\.relativePath) == [
        "apps/Shop/Sources/Shop/Checkout.swift", "libs/Core/Sources/Core/Order.swift",
      ])
    #expect(shop.occurrences.contains { $0.symbol == "scip-swift swiftpm Core . Core/" })
    #expect(shop.occurrences.contains { $0.symbol == "scip-swift swiftpm Core . Order#" })
  }

  @Test("a store that doesn't exist is refused, naming its path")
  func missingStore() throws {
    let path = "/nonexistent/scip-swift/DataStore"

    let error = #expect(throws: BuildError.self) {
      try IndexCommand.indexOneRepo(
        repoPath: "/nonexistent/scip-swift", output: nil, buildTool: nil, configuration: .debug,
        scheme: nil, cacheDir: nil, indexOnly: false, indexStorePath: path, symbolVersion: "")
    }

    #expect(error?.description == "--index-store-path \(path) doesn't exist.")
  }
}
