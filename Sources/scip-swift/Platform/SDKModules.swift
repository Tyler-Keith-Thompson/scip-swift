import Foundation

/// The names of the modules Apple's SDKs and the Swift toolchain provide, such as `SwiftUI`.
///
/// A module is one of these, the repository's own, or a package it depends on. The index store
/// doesn't say which, and where a file imports it says nothing either.
struct SDKModules {
  let names: Set<String>

  /// The modules Swift's compiler names in USRs that no SDK lists as a module.
  static let compilerModules: Set<String> = [
    "Swift", "_Concurrency", "_StringProcessing", "Builtin", USRSymbolParser.clangModule,
  ]

  init(names: Set<String>) {
    self.names = names.union(Self.compilerModules)
  }

  func contains(_ module: String) -> Bool { names.contains(module) }

  /// The modules of every platform in the developer directory `xcode-select -p` gives, so the
  /// answer doesn't depend on which platform the index store was built for.
  static func installed() -> SDKModules {
    guard let xcodeSelect = try? SubprocessRunner.resolveExecutable(named: "xcode-select"),
      let result = try? SubprocessRunner.run(
        executable: xcodeSelect, arguments: ["-p"], currentDirectory: "/"),
      result.exitCode == 0
    else { return SDKModules(names: []) }
    return SDKModules(
      developerDirectory: URL(
        fileURLWithPath: result.stdout.trimmingCharacters(in: .whitespacesAndNewlines)))
  }

  init(developerDirectory: URL) {
    // An Xcode has a directory for each platform; the command line tools have only SDKs.
    let platforms = Self.children(of: developerDirectory.appending(path: "Platforms"))
      .map { $0.appending(path: "Developer") }
    let sdks = (platforms + [developerDirectory])
      .flatMap { Self.children(of: $0.appending(path: "SDKs")) }
    let frameworks =
      sdks.map { $0.appending(path: "System/Library/Frameworks") }
      + platforms.map { $0.appending(path: "Library/Frameworks") }
    let swiftModules =
      sdks.map { $0.appending(path: "usr/lib/swift") }
      + platforms.map { $0.appending(path: "usr/lib") }
    let headers = sdks.map { $0.appending(path: "usr/include") }

    let frameworkNames = frameworks.flatMap(Self.children).flatMap { framework in
      [framework] + Self.children(of: framework.appending(path: "Frameworks"))
    }.filter { $0.pathExtension == "framework" }.map(Self.name)
    let swiftModuleNames = swiftModules.flatMap(Self.children)
      .filter { $0.pathExtension == "swiftmodule" }.map(Self.name)
    let moduleMaps = headers.flatMap { directory in
      let children = Self.children(of: directory)
      return children.filter { $0.pathExtension == "modulemap" }
        + children.map { $0.appending(path: "module.modulemap") }
    }
    self.init(
      names: Set(frameworkNames).union(swiftModuleNames)
        .union(moduleMaps.flatMap(Self.topLevelModules)))
  }

  private static func name(_ url: URL) -> String { url.deletingPathExtension().lastPathComponent }

  private static func children(of directory: URL) -> [URL] {
    (try? FileManager.default.contentsOfDirectory(
      at: directory, includingPropertiesForKeys: nil)) ?? []
  }

  /// The modules a module map declares at its top level, whose lines aren't indented.
  private static func topLevelModules(in moduleMap: URL) -> [String] {
    guard let text = try? String(contentsOf: moduleMap, encoding: .utf8) else { return [] }
    return text.split(whereSeparator: \.isNewline).compactMap { line in
      let words = line.split(separator: " ")
      guard line.first?.isWhitespace == false, let keyword = words.firstIndex(of: "module"),
        words[..<keyword].allSatisfy({ ["framework", "explicit"].contains($0) }),
        keyword + 1 < words.count
      else { return nil }
      return String(words[keyword + 1].prefix { $0.isLetter || $0.isNumber || $0 == "_" })
    }
  }
}
