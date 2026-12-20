import Foundation
import Testing

@testable import scip_swift

/// What the index says about the declarations in the source, through a real `swift build` of
/// Fixtures/DeclarationsFixture.
@Suite("DeclarationTests")
struct DeclarationTests {
  @Test("a signature is the declaration as written, with the type of a variable that leaves it out")
  func signatures() throws {
    let fixture = URL(fileURLWithPath: #filePath).deletingLastPathComponent()
      .deletingLastPathComponent().deletingLastPathComponent()
      .appendingPathComponent("Fixtures/DeclarationsFixture").path
    let expected = [
      "Shape#area.": "var area: Double { get }",
      "Square#": "public struct Square: Shape",
      "Square#side.": "public let side: Double",
      "Square#corners.": "public var corners: Int",
      "Square#init().": "public init(side: Double = 1)",
      "Square#area.": "public var area: Double",
      "Square#scaled().":
        "@discardableResult public func scaled<Factor: BinaryFloatingPoint>(by factor: Factor) -> Square where Factor: Sendable",
      "Corner#sharp.": "case sharp",
      "Corner#rounded.": "case rounded(radius: Double)",
    ]

    let index = try IndexCommand.indexOneRepo(
      repoPath: fixture, output: nil, buildTool: .swiftpm, configuration: .debug, scheme: nil,
      cacheDir: nil, indexOnly: false, symbolVersion: "")

    let prefix = "scip-swift swiftpm Shapes . "
    let actual = Dictionary(
      index.documents.flatMap(\.symbols).map {
        ($0.symbol.replacingOccurrences(of: prefix, with: ""), $0.signatureDocumentation.text)
      }, uniquingKeysWith: { first, _ in first })
    #expect(actual.filter { expected.keys.contains($0.key) } == expected)
  }

  @Test("a definition's enclosing range holds its documentation, its body and the calls in it")
  func enclosingRanges() throws {
    let fixture = URL(fileURLWithPath: #filePath).deletingLastPathComponent()
      .deletingLastPathComponent().deletingLastPathComponent()
      .appendingPathComponent("Fixtures/DeclarationsFixture").path
    let expected = [
      "Shapes . Square#init().": [12, 15],
      "Shapes . Square#area.": [17, 19],
      "Drawing . Canvas#draw().": [4, 6],
      "Drawing . Shapes/Square#draw().": [12, 14],
    ]

    let index = try IndexCommand.indexOneRepo(
      repoPath: fixture, output: nil, buildTool: .swiftpm, configuration: .debug, scheme: nil,
      cacheDir: nil, indexOnly: false, symbolVersion: "")

    let definitions = index.documents.flatMap(\.occurrences).filter {
      $0.symbolRoles & Int32(Scip_SymbolRole.definition.rawValue) != 0
    }
    let actual = Dictionary(
      definitions.map {
        (
          $0.symbol.replacingOccurrences(of: "scip-swift swiftpm ", with: ""),
          [$0.multiLineEnclosingRange.startLine, $0.multiLineEnclosingRange.endLine].map(Int.init)
        )
      }, uniquingKeysWith: { first, _ in first })
    #expect(actual.filter { expected.keys.contains($0.key) } == expected)
  }

  @Test("a member an extension adds belongs to the extension's module, and its uses name it")
  func extensionMembers() throws {
    let fixture = URL(fileURLWithPath: #filePath).deletingLastPathComponent()
      .deletingLastPathComponent().deletingLastPathComponent()
      .appendingPathComponent("Fixtures/DeclarationsFixture").path

    let index = try IndexCommand.indexOneRepo(
      repoPath: fixture, output: nil, buildTool: .swiftpm, configuration: .debug, scheme: nil,
      cacheDir: nil, indexOnly: false, symbolVersion: "")

    let canvas = try #require(
      index.documents.first { $0.relativePath == "Sources/Drawing/Canvas.swift" })
    let definitions = Set(
      index.documents.flatMap(\.occurrences)
        .filter { $0.symbolRoles & Int32(Scip_SymbolRole.definition.rawValue) != 0 }
        .map(\.symbol))
    #expect(definitions.contains("scip-swift swiftpm Drawing . Swift/String#shout()."))
    #expect(definitions.contains("scip-swift swiftpm Drawing . Shapes/Square#draw()."))
    #expect(definitions.contains("scip-swift swiftpm Shapes . Shape#isLarger()."))
    #expect(
      canvas.occurrences.contains { $0.symbol == "scip-swift swiftpm Shapes . Shape#isLarger()." })
  }

  @Test("a class Objective-C can see has its Swift name, in the module that declares it")
  func objectiveCClasses() throws {
    let fixture = URL(fileURLWithPath: #filePath).deletingLastPathComponent()
      .deletingLastPathComponent().deletingLastPathComponent()
      .appendingPathComponent("Fixtures/DeclarationsFixture").path

    let index = try IndexCommand.indexOneRepo(
      repoPath: fixture, output: nil, buildTool: .swiftpm, configuration: .debug, scheme: nil,
      cacheDir: nil, indexOnly: false, symbolVersion: "")

    let symbols = Set(index.documents.flatMap(\.symbols).map(\.symbol))
    #expect(symbols.contains("scip-swift swiftpm Drawing . Canvas#"))
    #expect(symbols.contains("scip-swift swiftpm Drawing . Canvas#draw()."))
    #expect(!symbols.contains { $0.contains("objc(") })
  }

  @Test("every compiled file defines its module, even one that only re-exports or compiles to nothing")
  func modules() throws {
    let fixture = URL(fileURLWithPath: #filePath).deletingLastPathComponent()
      .deletingLastPathComponent().deletingLastPathComponent()
      .appendingPathComponent("Fixtures/DeclarationsFixture").path
    let expected = [
      "Sources/Drawing/Canvas.swift": "scip-swift swiftpm Drawing . Drawing/",
      "Sources/Shapes/Shape.swift": "scip-swift swiftpm Shapes . Shapes/",
      "Sources/Shapes/SquareDescription.swift": "scip-swift swiftpm Shapes . Shapes/",
      "Sources/Umbrella/Umbrella.swift": "scip-swift swiftpm Umbrella . Umbrella/",
      "Sources/Umbrella/UnavailableHere.swift": "scip-swift swiftpm Umbrella . Umbrella/",
    ]

    let index = try IndexCommand.indexOneRepo(
      repoPath: fixture, output: nil, buildTool: .swiftpm, configuration: .debug, scheme: nil,
      cacheDir: nil, indexOnly: false, symbolVersion: "")

    let actual = Dictionary(
      uniqueKeysWithValues: index.documents.map { document in
        (document.relativePath, document.symbols.first { $0.kind == .module }?.symbol)
      })
    #expect(actual == expected)
  }

  @Test("a conformance another file of the module adds is recorded on the type's definition")
  func conformanceInAnotherFile() throws {
    let fixture = URL(fileURLWithPath: #filePath).deletingLastPathComponent()
      .deletingLastPathComponent().deletingLastPathComponent()
      .appendingPathComponent("Fixtures/DeclarationsFixture").path
    let expected = [
      "scip-swift swift Swift \(ToolchainInfo.pinnedSwiftVersion) CustomStringConvertible#",
      "scip-swift swiftpm Shapes . Shape#",
    ]

    let index = try IndexCommand.indexOneRepo(
      repoPath: fixture, output: nil, buildTool: .swiftpm, configuration: .debug, scheme: nil,
      cacheDir: nil, indexOnly: false, symbolVersion: "")

    let descriptions = index.documents.flatMap(\.symbols).filter {
      $0.symbol == "scip-swift swiftpm Shapes . Square#"
    }
    #expect(descriptions.count == 1)
    #expect(descriptions.first?.relationships.map(\.symbol) == expected)
  }
}
