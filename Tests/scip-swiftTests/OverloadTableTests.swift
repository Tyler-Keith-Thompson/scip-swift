import Testing

@testable import scip_swift

@Suite("OverloadTable")
struct OverloadTableTests {
  @Test("a symbol defined twice, by a file two targets compile, is one overload")
  func duplicateDefinitions() {
    let definitions = [("usr-a", 1), ("usr-a", 1), ("usr-b", 2)].map { usr, line in
      OverloadTable.Definition(
        usr: usr, module: "Shapes", containerNames: [], name: "draw", kind: .func,
        relativePath: "Draw.swift", line: line, utf8Column: 1)
    }

    let actual = OverloadTable(definitions: definitions)

    #expect(actual.index(forUSR: "usr-a") == 0)
    #expect(actual.index(forUSR: "usr-b") == 1)
  }
}
