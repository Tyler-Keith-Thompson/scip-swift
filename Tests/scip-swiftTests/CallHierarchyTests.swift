import Foundation
import Testing

@testable import scip_swift

/// Who calls what, read from the index alone: SCIP has no role for a call, so a consumer attributes
/// each reference to the innermost definition whose enclosing range holds it.
@Suite("CallHierarchyTests")
struct CallHierarchyTests {
  @Test("each function and property refers to exactly what its body uses")
  func callers() throws {
    let fixture = URL(fileURLWithPath: #filePath).deletingLastPathComponent()
      .deletingLastPathComponent().deletingLastPathComponent()
      .appendingPathComponent("Fixtures/HierarchiesFixture").path
    let expected: [String: Set<String>] = [
      "HierCore . Circle#area.": ["HierCore . Circle#radius."],
      "HierCore . Rect#area.": ["HierCore . Rect#width.", "HierCore . Rect#height."],
      "HierCore . Rect#description.": ["HierCore . Rect#width.", "HierCore . Rect#height."],
      "HierCore . Rect#`==`().": ["HierCore . Rect#width.", "HierCore . Rect#height."],
      "HierCore . Square#init().": ["HierCore . Square#side.", "HierCore . BaseWidget#init()."],
      "HierCore . Wheel#init().": ["HierCore . Wheel#spokes."],
      "HierCore . Wheel#area.": ["HierCore . Wheel#spokes."],
      // Dispatch through a generic constraint, an existential and a class.
      "HierCore . Wrapper#area.": ["HierCore . Wrapper#inner.", "HierCore . HierShape#area."],
      "HierCore . Wrapper#draw().": ["HierCore . Wrapper#inner.", "HierCore . HierDrawable#draw()."],
      "HierCore . drawAll().": ["HierCore . HierDrawable#draw()."],
      "HierCore . renderWidget().": ["HierCore . BaseWidget#render()."],
      // A memberwise initializer's label is a reference to its property.
      "HierCore . coreDriver().": [
        "HierCore . Circle#init().", "HierCore . Circle#radius.", "HierCore . drawAll().",
      ],
      "HierExt . HierCore/Circle#description.": ["HierCore . Circle#radius."],
      "HierExt . extCaller().": ["HierCore . coreDriver()."],
      "HierExt . extCallerOfCaller().": ["HierExt . extCaller()."],
    ]

    let index = try IndexCommand.indexOneRepo(
      repoPath: fixture, output: nil, buildTool: .swiftpm, configuration: .debug, scheme: nil,
      cacheDir: nil, indexOnly: false, symbolVersion: "")

    let repository = "scip-swift swiftpm "
    var actual: [String: Set<String>] = [:]
    for document in index.documents {
      let isDefinition = { (occurrence: Scip_Occurrence) in
        occurrence.symbolRoles & Int32(Scip_SymbolRole.definition.rawValue) != 0
      }
      let bodies = document.occurrences.filter(isDefinition).compactMap { definition in
        Self.enclosingRange(of: definition).map { (symbol: definition.symbol, range: $0) }
      }
      for reference in document.occurrences
      where !isDefinition(reference) && reference.symbol.hasPrefix(repository)
        && reference.symbol.hasSuffix(".")
      {
        let position = [
          reference.singleLineRange.line, reference.singleLineRange.startCharacter,
        ]
        let caller = bodies
          .filter {
            !position.lexicographicallyPrecedes($0.range.start)
              && position.lexicographicallyPrecedes($0.range.end)
          }
          .max { $0.range.start.lexicographicallyPrecedes($1.range.start) }
        guard let caller, caller.symbol.hasSuffix(".") else { continue }
        actual[String(caller.symbol.dropFirst(repository.count)), default: []]
          .insert(String(reference.symbol.dropFirst(repository.count)))
      }
    }
    #expect(actual == expected)
  }

  private static func enclosingRange(
    of occurrence: Scip_Occurrence
  ) -> (start: [Int32], end: [Int32])? {
    switch occurrence.typedEnclosingRange {
    case .singleLineEnclosingRange(let range):
      ([range.line, range.startCharacter], [range.line, range.endCharacter])
    case .multiLineEnclosingRange(let range):
      ([range.startLine, range.startCharacter], [range.endLine, range.endCharacter])
    case nil: nil
    }
  }
}
