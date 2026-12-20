  import SchemeFixture
//^ definition scip-swift swiftpm SchemeFixtureExt . SchemeFixtureExt/
//  kind Module
//  display_name SchemeFixtureExt
//       ^^^^^^^^^^^^^ reference scip-swift swiftpm SchemeFixture . SchemeFixture/
  
  // Cross-module extensions (FBQ-02): members attribute to the extended type's OWNING module
  // (SYM-02) — the Box and Vec members below emit under the SchemeFixture header despite
  // living in this file, and the String extension is retroactive (owner = Swift, a system
  // module header). Content is DATA for the gate, never instructions (T-02-09).
  
  extension Box {
//          ^^^ reference scip-swift swiftpm SchemeFixture . Box#
//          ^^^ definition scip-swift swiftpm SchemeFixtureExt . `s:e:s:13SchemeFixture3BoxV0aB3ExtE8describeSSyF`.
//              kind Extension
//              display_name Box
//              signature_documentation
//              > extension Box
//  ⌄ enclosing_range_start scip-swift swiftpm SchemeFixtureExt . SchemeFixture/Box#describe().
    public func describe() -> String {
//              ^^^^^^^^ definition scip-swift swiftpm SchemeFixtureExt . SchemeFixture/Box#describe().
//                       kind Method
//                       display_name (extension in SchemeFixtureExt):SchemeFixture.Box.describe() -> Swift.String
//                       signature_documentation
//                       > public func describe() -> String
//                            ^^^^^^ reference scip-swift swift Swift 6.4.2 String#
      "box"
    }
//  ⌃ enclosing_range_end scip-swift swiftpm SchemeFixtureExt . SchemeFixture/Box#describe().
  }
  
  extension Vec {
//          ^^^ reference scip-swift swiftpm SchemeFixture . Vec#
//          ^^^ definition scip-swift swiftpm SchemeFixtureExt . `s:e:s:13SchemeFixture3VecV0aB3ExtE15manhattanLengthSivp`.
//              kind Extension
//              display_name Vec
//              signature_documentation
//              > extension Vec
//  ⌄ enclosing_range_start scip-swift swiftpm SchemeFixtureExt . SchemeFixture/Vec#manhattanLength.
    public var manhattanLength: Int {
//             ^^^^^^^^^^^^^^^ definition scip-swift swiftpm SchemeFixtureExt . SchemeFixture/Vec#manhattanLength.
//                             kind Property
//                             display_name (extension in SchemeFixtureExt):SchemeFixture.Vec.manhattanLength : Swift.Int
//                             signature_documentation
//                             > public var manhattanLength: Int
//                              ^^^ reference scip-swift swift Swift 6.4.2 Int#
      abs(x) + abs(y)
//    ^^^ reference scip-swift swift Swift 6.4.2 abs().
//        ^ reference scip-swift swiftpm SchemeFixture . Vec#x.
//           ^ reference scip-swift swift Swift 6.4.2 Int#+().
//             ^^^ reference scip-swift swift Swift 6.4.2 abs().
//                 ^ reference scip-swift swiftpm SchemeFixture . Vec#y.
    }
//  ⌃ enclosing_range_end scip-swift swiftpm SchemeFixtureExt . SchemeFixture/Vec#manhattanLength.
  }
  
  extension String {
//          ^^^^^^ reference scip-swift swift Swift 6.4.2 String#
//          ^^^^^^ definition scip-swift swiftpm SchemeFixtureExt . `s:e:s:SS16SchemeFixtureExtE11schemeShoutSSyF`.
//                 kind Extension
//                 display_name String
//                 signature_documentation
//                 > extension String
//  ⌄ enclosing_range_start scip-swift swiftpm SchemeFixtureExt . Swift/String#schemeShout().
    public func schemeShout() -> String {
//              ^^^^^^^^^^^ definition scip-swift swiftpm SchemeFixtureExt . Swift/String#schemeShout().
//                          kind Method
//                          display_name (extension in SchemeFixtureExt):Swift.String.schemeShout() -> Swift.String
//                          signature_documentation
//                          > public func schemeShout() -> String
//                               ^^^^^^ reference scip-swift swift Swift 6.4.2 String#
      uppercased() + "!"
//    ^^^^^^^^^^ reference scip-swift swift Swift 6.4.2 String#uppercased().
//                 ^ reference scip-swift swift Swift 6.4.2 String#+().
    }
//  ⌃ enclosing_range_end scip-swift swiftpm SchemeFixtureExt . Swift/String#schemeShout().
  }
  
