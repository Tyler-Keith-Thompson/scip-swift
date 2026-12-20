import Foundation
import Testing

@testable import scip_swift

/// Requirement: run the full pipeline (build → IndexStore → SCIP) against a small real Swift
/// fixture repo (task 4.4). This actually shells out to `swift build`, so it's slower than the
/// unit tests but exercises real behavior end-to-end, per project convention (no mocks).
@Suite("Integration: build -> IndexStore -> SCIP")
struct IntegrationTests {
  @Test("full pipeline produces a valid SCIP index for the fixture package")
  func fullPipeline() throws {
    let fixtureRepoPath = Self.fixtureRepoPath()
    let fixtureBuildPath = (fixtureRepoPath as NSString).appendingPathComponent(".build")
    defer { try? FileManager.default.removeItem(atPath: fixtureBuildPath) }

    let workDirectory = try Self.makeTemporaryDirectory()
    defer { try? FileManager.default.removeItem(atPath: workDirectory) }

    let runner = SwiftPMBuildRunner(
      repoPath: fixtureRepoPath,
      configuration: .debug,
      scratchPath: (workDirectory as NSString).appendingPathComponent("scratch")
    )
    let buildResult = try runner.produceIndexStore()

    let builder = SCIPIndexBuilder(
      repoPath: fixtureRepoPath,
      indexStorePath: buildResult.indexStorePath,
      databasePath: (workDirectory as NSString).appendingPathComponent("index-db"),
      buildToolName: BuildTool.swiftpm.rawValue,
      converterVersion: "test"
    )
    let index = try builder.build()

    #expect(index.documents.count == 1)
    let document = try #require(index.documents.first)
    #expect(document.relativePath == "Sources/MiniSwiftPackage/Greeter.swift")
    #expect(document.language == "Swift")
    #expect(!document.occurrences.isEmpty)

    let displayNames = Set(document.symbols.map(\.displayName))
    #expect(displayNames.contains("MiniSwiftPackage.Greeter"), "struct Greeter should be demangled")
    #expect(
      displayNames.contains("MiniSwiftPackage.Greeter.greet() -> Swift.String"),
      "greet() should be demangled"
    )

    let greetSymbol = try #require(
      document.symbols.first { $0.displayName == "MiniSwiftPackage.Greeter.greet() -> Swift.String" }
    )
    #expect(
      greetSymbol.symbol == "scip-swift swiftpm MiniSwiftPackage . Greeter#greet().",
      "canonical symbol string must be the descriptor-chain form (raw USRs are gone)"
    )

    // Exact-range tracer (RANGE-01): `name` in `  public let name: String` has the exact extent
    // [13,17), and its use in the interpolation on line 8 has [14,18).
    let nameRanges = document.occurrences
      .filter { $0.symbol == "scip-swift swiftpm MiniSwiftPackage . Greeter#name." }
      .map(\.singleLineRange)
    #expect(
      nameRanges.contains { $0.line == 1 && $0.startCharacter == 13 && $0.endCharacter == 17 })
    #expect(
      nameRanges.contains { $0.line == 8 && $0.startCharacter == 14 && $0.endCharacter == 18 })

    #expect(index.metadata.toolInfo.name == "scip-swift")
  }

  @Test("canonical descriptor symbols replace raw USRs end-to-end")
  func canonicalSymbolsReplaceRawUSRs() throws {
    let fixtureRepoPath = Self.fixtureRepoPath()
    let fixtureBuildPath = (fixtureRepoPath as NSString).appendingPathComponent(".build")
    defer { try? FileManager.default.removeItem(atPath: fixtureBuildPath) }

    let workDirectory = try Self.makeTemporaryDirectory()
    defer { try? FileManager.default.removeItem(atPath: workDirectory) }

    let runner = SwiftPMBuildRunner(
      repoPath: fixtureRepoPath,
      configuration: .debug,
      scratchPath: (workDirectory as NSString).appendingPathComponent("scratch")
    )
    let buildResult = try runner.produceIndexStore()

    let builder = SCIPIndexBuilder(
      repoPath: fixtureRepoPath,
      indexStorePath: buildResult.indexStorePath,
      databasePath: (workDirectory as NSString).appendingPathComponent("index-db"),
      buildToolName: BuildTool.swiftpm.rawValue,
      converterVersion: "test"
    )
    let index = try builder.build()

    let document = try #require(
      index.documents.first { $0.relativePath == "Sources/MiniSwiftPackage/Greeter.swift" }
    )
    let occurrenceSymbols = Set(document.occurrences.map(\.symbol))
    let definedSymbols = Set(document.symbols.map(\.symbol))

    // The frozen Phase-1 scheme (SYM-03): descriptor chains, not escaped USRs. The struct is a
    // Type descriptor (`Greeter#`), the method a Method descriptor (`greet().`).
    #expect(
      occurrenceSymbols.contains("scip-swift swiftpm MiniSwiftPackage . Greeter#"),
      "Greeter struct definition/reference must carry the canonical Type descriptor symbol"
    )
    #expect(
      occurrenceSymbols.contains("scip-swift swiftpm MiniSwiftPackage . Greeter#greet()."),
      "greet method must carry the canonical Method descriptor symbol"
    )
    #expect(
      definedSymbols.contains("scip-swift swiftpm MiniSwiftPackage . Greeter#"),
      "Greeter must have a SymbolInformation under its canonical symbol string"
    )
    #expect(
      definedSymbols.contains("scip-swift swiftpm MiniSwiftPackage . Greeter#greet()."),
      "greet must have a SymbolInformation under its canonical symbol string"
    )
    // Parameters take the D-06 raw-USR fallback in this phase (their canonical form needs
    // enclosing-function container parsing); the struct and the method must NOT fall back.
    #expect(
      !occurrenceSymbols.contains("`s:16MiniSwiftPackage7GreeterV`."),
      "the Greeter struct must not embed its raw USR once the canonical scheme is wired"
    )
    #expect(
      !occurrenceSymbols.contains("`s:16MiniSwiftPackage7GreeterV5greetSSyF`."),
      "the greet method must not embed its raw USR once the canonical scheme is wired"
    )
  }

  @Test("demangle off reproduces v0.2.x opaque display names")
  func demangleOffReproducesV02xDisplayNames() throws {
    let fixtureRepoPath = Self.fixtureRepoPath()
    let workDirectory = try Self.makeTemporaryDirectory()
    defer { try? FileManager.default.removeItem(atPath: workDirectory) }

    let runner = SwiftPMBuildRunner(
      repoPath: fixtureRepoPath,
      configuration: .debug,
      scratchPath: (workDirectory as NSString).appendingPathComponent("scratch")
    )
    let buildResult = try runner.produceIndexStore()

    let builder = SCIPIndexBuilder(
      repoPath: fixtureRepoPath,
      indexStorePath: buildResult.indexStorePath,
      databasePath: (workDirectory as NSString).appendingPathComponent("index-db"),
      buildToolName: BuildTool.swiftpm.rawValue,
      converterVersion: "test",
      demangle: false
    )
    let index = try builder.build()

    let document = try #require(index.documents.first)
    let displayNames = Set(document.symbols.map(\.displayName))
    #expect(displayNames.contains("Greeter"), "v0.2.x parity: short struct name")
    #expect(displayNames.contains("greet()"), "v0.2.x parity: short method name")
    #expect(displayNames.contains("name"), "v0.2.x parity: short property name")
    #expect(
      !displayNames.contains("MiniSwiftPackage.Greeter"),
      "demangled names must not appear with demangling off"
    )
  }

  @Test("external symbols stay empty when demangle is off")
  func externalSymbolsStayEmptyWhenDemangleOff() throws {
    let fixtureRepoPath = Self.fixtureRepoPath()
    let workDirectory = try Self.makeTemporaryDirectory()
    defer { try? FileManager.default.removeItem(atPath: workDirectory) }

    let runner = SwiftPMBuildRunner(
      repoPath: fixtureRepoPath,
      configuration: .debug,
      scratchPath: (workDirectory as NSString).appendingPathComponent("scratch")
    )
    let buildResult = try runner.produceIndexStore()

    let builder = SCIPIndexBuilder(
      repoPath: fixtureRepoPath,
      indexStorePath: buildResult.indexStorePath,
      databasePath: (workDirectory as NSString).appendingPathComponent("index-db"),
      buildToolName: BuildTool.swiftpm.rawValue,
      converterVersion: "test",
      demangle: false
    )
    let index = try builder.build()

    #expect(!index.externalSymbols.isEmpty, "fixture must reference at least one external symbol (String)")
    #expect(
      index.externalSymbols.allSatisfy { $0.displayName.isEmpty },
      "v0.2.x parity: external symbols carry no display names when demangling is off"
    )
  }

  @Test("external symbols carry demangled display names when demangle is on")
  func externalSymbolsCarryDemangledNamesWhenDemangleOn() throws {
    let fixtureRepoPath = Self.fixtureRepoPath()
    let workDirectory = try Self.makeTemporaryDirectory()
    defer { try? FileManager.default.removeItem(atPath: workDirectory) }

    let runner = SwiftPMBuildRunner(
      repoPath: fixtureRepoPath,
      configuration: .debug,
      scratchPath: (workDirectory as NSString).appendingPathComponent("scratch")
    )
    let buildResult = try runner.produceIndexStore()

    let builder = SCIPIndexBuilder(
      repoPath: fixtureRepoPath,
      indexStorePath: buildResult.indexStorePath,
      databasePath: (workDirectory as NSString).appendingPathComponent("index-db"),
      buildToolName: BuildTool.swiftpm.rawValue,
      converterVersion: "test"
    )
    let index = try builder.build()

    #expect(!index.externalSymbols.isEmpty)
    let displayNames = index.externalSymbols.map(\.displayName)
    #expect(
      displayNames.contains { $0.contains("Swift.String") },
      "stdlib String references should carry demangled external display names"
    )

    let demangler = try #require(USRDemangler.load())
    for external in index.externalSymbols {
      let expected = displayNamesSafeDemangle(demangler, external.symbol)
      if let expected {
        #expect(
          external.displayName == expected,
          "external whose USR demangles must not be empty: \(external.symbol)"
        )
      }
    }

    let symbols = index.externalSymbols.map(\.symbol)
    #expect(symbols == symbols.sorted(), "external symbol ordering must be unchanged")
  }

  private func displayNamesSafeDemangle(_ demangler: USRDemangler, _ canonicalSymbol: String) -> String? {
    guard let usr = Self.usrFromCanonicalSymbolString(canonicalSymbol) else { return nil }
    return demangler.demangledDisplayName(usr: usr)
  }

  private static func usrFromCanonicalSymbolString(_ symbolString: String) -> String? {
    guard let separator = symbolString.lastIndex(of: " ") else { return nil }
    let descriptor = symbolString[separator...].dropFirst()
    guard descriptor.hasSuffix(".") else { return nil }
    let body = descriptor.dropLast()
    if body.hasPrefix("`"), body.hasSuffix("`") {
      return String(body.dropFirst().dropLast()).replacingOccurrences(of: "``", with: "`")
    }
    return String(body)
  }

  @Test("Unicode fixture emits the hand-computed F4 range table")
  func unicodeFixtureEmitsHandComputedF4RangeTable() throws {
    let fixtureRepoPath = Self.unicodeFixtureRepoPath()
    let fixtureBuildPath = (fixtureRepoPath as NSString).appendingPathComponent(".build")
    defer { try? FileManager.default.removeItem(atPath: fixtureBuildPath) }

    let workDirectory = try Self.makeTemporaryDirectory()
    defer { try? FileManager.default.removeItem(atPath: workDirectory) }

    let runner = SwiftPMBuildRunner(
      repoPath: fixtureRepoPath,
      configuration: .debug,
      scratchPath: (workDirectory as NSString).appendingPathComponent("scratch")
    )
    let buildResult = try runner.produceIndexStore()

    let builder = SCIPIndexBuilder(
      repoPath: fixtureRepoPath,
      indexStorePath: buildResult.indexStorePath,
      databasePath: (workDirectory as NSString).appendingPathComponent("index-db"),
      buildToolName: BuildTool.swiftpm.rawValue,
      converterVersion: "test"
    )
    let index = try builder.build()

    let document = try #require(
      index.documents.first { $0.relativePath == "Sources/UnicodeRange/main.swift" }
    )
    #expect(!document.occurrences.isEmpty)

    // F4 (research §Key Verified Facts): 0-based UTF-8 byte columns, hand-computed against the
    // fixture's exact bytes.
    // Swift mangles the non-ASCII identifier 名前 as `006ldrIFb` inside the USR.
    func expectRow(
      _ symbolString: String, _ line: Int32, _ start: Int32, _ end: Int32, _ what: String
    ) {
      let rows = document.occurrences
        .filter { $0.symbol == symbolString }
        .map(\.singleLineRange)
      #expect(!rows.isEmpty, "fixture must emit \(what) occurrences")
      #expect(
        rows.contains { $0.line == line && $0.startCharacter == start && $0.endCharacter == end },
        "\(what) must carry the F4 range [\(start),\(end)) on line \(line)"
      )
    }

    expectRow("scip-swift swiftpm UnicodeRange . emoji.", 0, 4, 9, "emoji definition")
    expectRow(
      "scip-swift swiftpm UnicodeRange . `名前`.", 1, 4, 10, "名前 definition (punycode-resolved identifier)")
    expectRow("scip-swift swiftpm UnicodeRange . greet().", 1, 13, 18, "greet reference")
    expectRow("scip-swift swiftpm UnicodeRange . greet().", 3, 5, 10, "greet definition")
    expectRow(
      "local name", 3, 11, 15, "name parameter definition")
    expectRow("scip-swift swift Swift \(ToolchainInfo.pinnedSwiftVersion) String#", 3, 17, 23, "first String reference")
    expectRow("scip-swift swift Swift \(ToolchainInfo.pinnedSwiftVersion) String#", 3, 28, 34, "second String reference")
    expectRow(
      "scip-swift swift Swift \(ToolchainInfo.pinnedSwiftVersion) String#init().", 4, 2, 3, "init(stringInterpolation:)")
    expectRow(
      "local name", 4, 12, 16, "name reference inside the interpolation")
  }

  @Test("source with syntax errors still indexes with exact ends on valid regions")
  func brokenSourceStillIndexesWithExactEnds() throws {
    let fixtureRepoPath = Self.brokenSourceFixtureRepoPath()
    let fixtureBuildPath = (fixtureRepoPath as NSString).appendingPathComponent(".build")
    defer { try? FileManager.default.removeItem(atPath: fixtureBuildPath) }

    let sourcePath = (fixtureRepoPath as NSString)
      .appendingPathComponent("Sources/BrokenSource/Recoverable.swift")
    let validSource = try String(contentsOfFile: sourcePath, encoding: .utf8)
    defer { try? validSource.write(toFile: sourcePath, atomically: true, encoding: .utf8) }

    let workDirectory = try Self.makeTemporaryDirectory()
    defer { try? FileManager.default.removeItem(atPath: workDirectory) }

    let runner = SwiftPMBuildRunner(
      repoPath: fixtureRepoPath,
      configuration: .debug,
      scratchPath: (workDirectory as NSString).appendingPathComponent("scratch")
    )
    let buildResult = try runner.produceIndexStore()

    // Corrupt AFTER the build: the index store keeps the anchors from the valid compile while
    // the refiner parses the now-unparseable content — the stale-index case RANGE-03 guards.
    // (swift build fails hard on any syntax error, even inside inactive #if branches, so a
    // committed broken file can never produce occurrences to refine.)
    try Self.corruptedSource.write(toFile: sourcePath, atomically: true, encoding: .utf8)

    let builder = SCIPIndexBuilder(
      repoPath: fixtureRepoPath,
      indexStorePath: buildResult.indexStorePath,
      databasePath: (workDirectory as NSString).appendingPathComponent("index-db"),
      buildToolName: BuildTool.swiftpm.rawValue,
      converterVersion: "test"
    )
    let index = try builder.build()

    let document = try #require(
      index.documents.first { $0.relativePath == "Sources/BrokenSource/Recoverable.swift" }
    )
    #expect(!document.occurrences.isEmpty)

    // Parser.parse never throws: the corrupted file still yields a token map, and line 0 is
    // byte-identical, so its anchors hit `.present` tokens and keep exact ends.
    let valueRanges = document.occurrences
      .filter { $0.symbol == "scip-swift swiftpm BrokenSource . value." }
      .map(\.singleLineRange)
    #expect(
      valueRanges.contains { $0.line == 0 && $0.startCharacter == 4 && $0.endCharacter == 9 })

    // tailValue's anchor, line 8 of the valid compile, is past the end of the corrupted content, so
    // its end is approximated from its name's length.
    let tailValueRanges = document.occurrences
      .filter { $0.symbol == "scip-swift swiftpm BrokenSource . tailValue." }
      .map(\.singleLineRange)
    #expect(
      tailValueRanges.contains { $0.line == 8 && $0.startCharacter == 4 && $0.endCharacter == 13 })
  }

  @Test("DocumentationFixture end-to-end: docs, exclusions, one parse per file, cache pair")
  func documentationFixtureEndToEnd() throws {
    let fixtureRepoPath = Self.documentationFixtureRepoPath()
    let fixtureBuildPath = (fixtureRepoPath as NSString).appendingPathComponent(".build")
    defer { try? FileManager.default.removeItem(atPath: fixtureBuildPath) }

    let workDirectory = try Self.makeTemporaryDirectory()
    defer { try? FileManager.default.removeItem(atPath: workDirectory) }

    let runner = SwiftPMBuildRunner(
      repoPath: fixtureRepoPath,
      configuration: .debug,
      scratchPath: (workDirectory as NSString).appendingPathComponent("scratch")
    )
    let buildResult = try runner.produceIndexStore()
    let databasePath = (workDirectory as NSString).appendingPathComponent("index-db")

    let builder = SCIPIndexBuilder(
      repoPath: fixtureRepoPath,
      indexStorePath: buildResult.indexStorePath,
      databasePath: databasePath,
      buildToolName: BuildTool.swiftpm.rawValue,
      converterVersion: "test"
    )
    let index = try builder.build()

    #expect(index.documents.count == 1)
    let document = try #require(
      index.documents.first { $0.relativePath == "Sources/DocumentationFixture/Documented.swift" }
    )

    func expectDoc(_ symbolString: String, _ expected: String, _ what: String) throws {
      let symbol = try #require(
        document.symbols.first { $0.symbol == symbolString },
        "\(what) must appear in the document's symbols"
      )
      #expect(
        symbol.documentation == [expected],
        "\(what) must carry exactly its normalized doc — got \(symbol.documentation)"
      )
    }

    try expectDoc("scip-swift swiftpm DocumentationFixture . add().", "Adds two integers.", "documented func add")
    try expectDoc(
      "scip-swift swiftpm DocumentationFixture . compute().",
      "Computes with an attribute between the doc and the declaration.",
      "attributed func compute (doc keyed at the name token past the attribute)"
    )
    try expectDoc(
      "scip-swift swiftpm DocumentationFixture . blocky().",
      "Block doc first.\n- parameter value: an int\n\nBlock second paragraph.",
      "block-documented func blocky"
    )
    try expectDoc(
      "scip-swift swiftpm DocumentationFixture . noisy().",
      "Documented with noise interleaved.",
      "func noisy with a plain comment between doc and decl"
    )
    try expectDoc("scip-swift swiftpm DocumentationFixture . Documented#", "A documented container.", "class Documented")
    try expectDoc("scip-swift swiftpm DocumentationFixture . Documented#stored.", "A stored value with accessors.", "var stored definition")
    try expectDoc("scip-swift swiftpm DocumentationFixture . Documented#frozen.", "Frozen constant.", "let frozen")
    try expectDoc("scip-swift swiftpm DocumentationFixture . Documented#init().", "Makes a documented thing.", "init")
    try expectDoc(
      "scip-swift swiftpm DocumentationFixture . Documented#Whole#", "Documented container alias.",
      "typealias Whole")
    try expectDoc("scip-swift swiftpm DocumentationFixture . Spectrum#", "Color spectrum.", "enum Spectrum")
    try expectDoc("scip-swift swiftpm DocumentationFixture . Spectrum#red.", "Warm hue.", "enum case red")
    try expectDoc("scip-swift swiftpm DocumentationFixture . Spectrum#blue.", "Cool hue.", "enum case blue")
    try expectDoc("scip-swift swiftpm DocumentationFixture . Documented#helper().", "Extension helper.", "extension member helper")

    let subtract = try #require(
      document.symbols.first { $0.symbol == "scip-swift swiftpm DocumentationFixture . subtract()." }
    )
    #expect(subtract.documentation.isEmpty, "undocumented func must keep documentation empty")

    // DOCS-02 end-to-end: every excluded comment class embeds DOCSMARKER and no documentation
    // field anywhere in the index contains it.
    for doc in index.documents {
      for symbol in doc.symbols {
        #expect(
          !symbol.documentation.contains { $0.contains("DOCSMARKER") },
          "excluded comment leaked into documentation of \(symbol.symbol)"
        )
      }
    }
    for external in index.externalSymbols {
      #expect(
        !external.documentation.contains { $0.contains("DOCSMARKER") },
        "excluded comment leaked into external symbol documentation"
      )
    }

    // DOCS-03 end-to-end: exactly one parse per document's absolute source path.
    for doc in index.documents {
      let absolutePath = (fixtureRepoPath as NSString).appendingPathComponent(doc.relativePath)
      #expect(
        SwiftSyntaxRefiner.parseCount(forFilePath: absolutePath) == 1,
        "\(doc.relativePath) must be parsed exactly once by the fresh run"
      )
    }

    // Cache run-pair (research D5b): a second builder over the same build through one
    // CacheStore serves byte-identical output, identical documentation, and no new parses.
    let cacheDir = (workDirectory as NSString).appendingPathComponent("cache")
    let store = CacheStore(cacheDir: cacheDir)

    let cacheBuilder1 = SCIPIndexBuilder(
      repoPath: fixtureRepoPath,
      indexStorePath: buildResult.indexStorePath,
      databasePath: databasePath,
      buildToolName: BuildTool.swiftpm.rawValue,
      converterVersion: "test",
      cacheStore: store
    )
    let cacheIndex1 = try cacheBuilder1.build()
    let cacheData1 = try cacheIndex1.serializedData()

    var countsAfterCacheRun1: [String: Int] = [:]
    for doc in cacheIndex1.documents {
      let absolutePath = (fixtureRepoPath as NSString).appendingPathComponent(doc.relativePath)
      countsAfterCacheRun1[absolutePath] = SwiftSyntaxRefiner.parseCount(forFilePath: absolutePath)
    }

    let cacheBuilder2 = SCIPIndexBuilder(
      repoPath: fixtureRepoPath,
      indexStorePath: buildResult.indexStorePath,
      databasePath: databasePath,
      buildToolName: BuildTool.swiftpm.rawValue,
      converterVersion: "test",
      cacheStore: store
    )
    let cacheIndex2 = try cacheBuilder2.build()
    let cacheData2 = try cacheIndex2.serializedData()

    #expect(cacheData1 == cacheData2, "cache-hit second run must be byte-identical")
    for doc in cacheIndex2.documents {
      let absolutePath = (fixtureRepoPath as NSString).appendingPathComponent(doc.relativePath)
      #expect(
        SwiftSyntaxRefiner.parseCount(forFilePath: absolutePath)
          == countsAfterCacheRun1[absolutePath],
        "cache hit must add zero parses for \(doc.relativePath)"
      )
    }

    let cacheDocument2 = try #require(
      cacheIndex2.documents.first {
        $0.relativePath == "Sources/DocumentationFixture/Documented.swift"
      }
    )
    let cachedAdd = try #require(
      cacheDocument2.symbols.first { $0.symbol == "scip-swift swiftpm DocumentationFixture . add()." }
    )
    #expect(
      cachedAdd.documentation == ["Adds two integers."],
      "cached run must serve documentation identical to the fresh run"
    )
  }

  @Test("index --help advertises --no-demangle")
  func helpListsNoDemangleFlag() throws {
    let result = try SubprocessRunner.run(
      executable: Self.builtBinaryPath(),
      arguments: ["index", "--help"],
      currentDirectory: "/"
    )
    #expect(result.combinedOutput.contains("--no-demangle"))
  }

  private static func fixtureRepoPath() -> String {
    // Tests/scip-swiftTests/IntegrationTests.swift -> repo root
    let repoRoot = URL(fileURLWithPath: #filePath)
      .deletingLastPathComponent()
      .deletingLastPathComponent()
      .deletingLastPathComponent()
    return repoRoot.appendingPathComponent("Fixtures/MiniSwiftPackage").path
  }

  static func unicodeFixtureRepoPath() -> String {
    let repoRoot = URL(fileURLWithPath: #filePath)
      .deletingLastPathComponent()
      .deletingLastPathComponent()
      .deletingLastPathComponent()
    return repoRoot.appendingPathComponent("Fixtures/UnicodeRangeFixture").path
  }

  private static func brokenSourceFixtureRepoPath() -> String {
    let repoRoot = URL(fileURLWithPath: #filePath)
      .deletingLastPathComponent()
      .deletingLastPathComponent()
      .deletingLastPathComponent()
    return repoRoot.appendingPathComponent("Fixtures/BrokenSourceFixture").path
  }

  static func documentationFixtureRepoPath() -> String {
    let repoRoot = URL(fileURLWithPath: #filePath)
      .deletingLastPathComponent()
      .deletingLastPathComponent()
      .deletingLastPathComponent()
    return repoRoot.appendingPathComponent("Fixtures/DocumentationFixture").path
  }

  private static let corruptedSource = """
    let value = 21
    func readValue() -> Int { value }
    struct Recoverable { let ok = 1 }

    struct { let x: = }
    let tailValue = 9
    """

  private static func makeTemporaryDirectory() throws -> String {
    let path = (NSTemporaryDirectory() as NSString).appendingPathComponent("scip-swift-tests-\(UUID().uuidString)")
    try FileManager.default.createDirectory(atPath: path, withIntermediateDirectories: true)
    return path
  }

  private static func builtBinaryPath() -> String {
    let repoRoot = URL(fileURLWithPath: #filePath)
      .deletingLastPathComponent()
      .deletingLastPathComponent()
      .deletingLastPathComponent()
    return repoRoot.appendingPathComponent(".build/debug/scip-swift").path
  }
}
