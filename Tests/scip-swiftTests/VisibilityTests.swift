import Foundation
import Testing

@testable import scip_swift

/// `SymbolInformation.visibility` (scip-code/scip#532), through a real `swift build` of
/// Fixtures/VisibilityFixture.
@Suite("VisibilityTests")
struct VisibilityTests {
  @Test("each symbol has the visibility its declaration or its context gives it")
  func declaredVisibility() throws {
    let fixture = URL(fileURLWithPath: #filePath).deletingLastPathComponent()
      .deletingLastPathComponent().deletingLastPathComponent()
      .appendingPathComponent("Fixtures/VisibilityFixture").path
    let expected: [String: Scip_Visibility] = [
      "OpenClass#": .public,
      "OpenClass#init().": .public,
      "OpenClass#openMethod().": .public,
      "PublicStruct#": .public,
      "PublicStruct#publicProperty.": .public,
      "PublicStruct#publicProperty().": .public,
      "PublicStruct#`publicProperty=`().": .public,
      "PublicStruct#privatelySet.": .public,
      "PublicStruct#privatelySet().": .public,
      "PublicStruct#`privatelySet=`().": .private,
      "PublicStruct#defaultProperty.": .packagePrivate,
      "PublicStruct#computed.": .public,
      "PublicStruct#computed().": .public,
      "PublicStruct#explicitAccessors().": .public,
      "PublicStruct#`explicitAccessors=`().": .packagePrivate,
      "PublicStruct#`==`().": .public,
      "PublicStruct#privateProperty.": .private,
      "PublicStruct#fileprivateMethod().": .private,
      // The memberwise initializers, which no declaration writes.
      "PublicStruct#init().": .unspecifiedVisibility,
      "PackageStruct#": .packagePrivate,
      "DefaultStruct#": .packagePrivate,
      "DefaultStruct#publicMethodOfInternal().": .public,
      "PrivateStruct#": .private,
      "PrivateStruct#defaultMethodOfPrivate().": .packagePrivate,
      "PublicProtocol#publicRequirement().": .public,
      "PublicProtocol#Element#": .public,
      "DefaultProtocol#defaultRequirement().": .packagePrivate,
      "PublicEnum#publicCase.": .public,
      "PublicEnum#defaultEnumMethod().": .packagePrivate,
      "PrivateEnum#privateCase.": .private,
      "PublicStruct#defaultExtensionMethod().": .packagePrivate,
      "PublicStruct#publicExtensionMethod().": .public,
      "PublicStruct#internalInPublicExtension().": .packagePrivate,
      "PublicStruct#privateExtensionMethod().": .private,
      "PublicAlias#": .public,
      "spiFunction().": .public,
      "publicFunction().": .public,
      "defaultFunction().": .packagePrivate,
    ]

    let index = try IndexCommand.indexOneRepo(
      repoPath: fixture, output: nil, buildTool: .swiftpm, configuration: .debug, scheme: nil,
      cacheDir: nil, indexOnly: false, symbolVersion: "")

    let prefix = "scip-swift swiftpm VisibilityFixture . "
    let actual = Dictionary(
      uniqueKeysWithValues: index.documents.flatMap(\.symbols).map {
        ($0.symbol.replacingOccurrences(of: prefix, with: ""), $0.visibility)
      })
    #expect(actual.filter { expected.keys.contains($0.key) } == expected)
  }

  @Test("parameters and declarations inside a function have no visibility")
  func localsAreUnset() throws {
    let fixture = URL(fileURLWithPath: #filePath).deletingLastPathComponent()
      .deletingLastPathComponent().deletingLastPathComponent()
      .appendingPathComponent("Fixtures/VisibilityFixture").path

    let index = try IndexCommand.indexOneRepo(
      repoPath: fixture, output: nil, buildTool: .swiftpm, configuration: .debug, scheme: nil,
      cacheDir: nil, indexOnly: false, symbolVersion: "")

    let actual = index.documents.flatMap(\.symbols).filter {
      $0.kind == .parameter || $0.symbol.hasPrefix("local ")
        || $0.displayName.contains("NestedInFunction")
    }
    #expect(!actual.isEmpty)
    #expect(actual.allSatisfy { $0.visibility == .unspecifiedVisibility })
  }
}
