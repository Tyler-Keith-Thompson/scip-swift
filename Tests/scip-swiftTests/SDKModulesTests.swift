import Foundation
import Testing

@testable import scip_swift

@Suite("SDKModules")
struct SDKModulesTests {
  @Test("frameworks, Swift modules and module maps of every platform's SDK are its modules")
  func developerDirectory() throws {
    let developer = FileManager.default.temporaryDirectory
      .appendingPathComponent("scip-swift-sdks-\(UUID().uuidString)")
    defer { try? FileManager.default.removeItem(at: developer) }
    let sdk = "Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk"
    for directory in [
      "\(sdk)/System/Library/Frameworks/UIKit.framework",
      "\(sdk)/usr/lib/swift/Observation.swiftmodule",
      "\(sdk)/usr/include",
      "Platforms/MacOSX.platform/Developer/Library/Frameworks/XCTest.framework",
    ] {
      try FileManager.default.createDirectory(
        at: developer.appendingPathComponent(directory), withIntermediateDirectories: true)
    }
    try """
      module SQLite3 [system] {
        module Nested {}
      }
      """.write(
      to: developer.appendingPathComponent("\(sdk)/usr/include/module.modulemap"),
      atomically: true, encoding: .utf8)
    let expected = SDKModules.compilerModules.union(["UIKit", "Observation", "SQLite3", "XCTest"])

    let actual = SDKModules(developerDirectory: developer).names

    #expect(actual == expected)
  }

  @Test("a developer directory that doesn't exist leaves the compiler's own modules")
  func missingDeveloperDirectory() {
    let actual = SDKModules(developerDirectory: URL(fileURLWithPath: "/nonexistent")).names

    #expect(actual == SDKModules.compilerModules)
  }
}
