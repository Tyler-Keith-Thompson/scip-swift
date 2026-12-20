  import Testing
//^ definition scip-swift swiftpm SchemeFixtureTests . SchemeFixtureTests/
//  kind Module
//  display_name SchemeFixtureTests
//       ^^^^^^^ reference scip-swift swift Testing 6.4.2 Testing/
  
  @testable import SchemeFixture
//                 ^^^^^^^^^^^^^ reference scip-swift swiftpm SchemeFixture . SchemeFixture/
  @testable import SchemeFixtureExt
//                 ^^^^^^^^^^^^^^^^ reference scip-swift swiftpm SchemeFixtureExt . SchemeFixtureExt/
  
  // Test-target category of the FBQ-02 corpus: exercising every fixture category from test
  // code compiles this target into the same index store (the gate builds with --build-tests),
  // so Tests/SchemeFixtureTests/SchemeFixtureTests.swift is an indexed document too.
  
//⌄ enclosing_range_start scip-swift swiftpm SchemeFixtureTests . SchemeFixtureTests#
  @Suite("SchemeFixture exercises every category end-to-end")
//^ reference scip-swift swift Swift 6.4.2 Array#init().
//^ reference scip-swift swift Testing 6.4.2 SourceLocation#
//^ reference scip-swift swift Testing 6.4.2 Test#
//^ reference scip-swift swift Testing 6.4.2 Testing/
//^ definition scip-swift swiftpm SchemeFixtureTests . $s18SchemeFixtureTestsAA5SuitefMp_17testContentRecordfMu_.
//  kind Variable
//  display_name SchemeFixtureTests.($s18SchemeFixtureTestsAA5SuitefMp_17testContentRecordfMu_ in _CB367A20D500AA4CD95DF30D62A4EC61) : (kind: Swift.UInt32, reserved1: Swift.UInt32, accessor: @convention(c) (Swift.UnsafeMutableRawPointer, Swift.UnsafeRawPointer, Swift.UnsafeRawPointer?, Swift.UInt) -> Swift.Bool, context: Swift.UInt, reserved2: Swift.UInt)
//  signature_documentation
//  > var $s18SchemeFixtureTestsAA5SuitefMp_17testContentRecordfMu_
//^ reference scip-swift swiftpm SchemeFixtureTests . $s18SchemeFixtureTestsAA5SuitefMp_9generatorfMu_().
//^ definition scip-swift swiftpm SchemeFixtureTests . $s18SchemeFixtureTestsAA5SuitefMp_9generatorfMu_().
//  kind Function
//  display_name SchemeFixtureTests.($s18SchemeFixtureTestsAA5SuitefMp_9generatorfMu_ in _CB367A20D500AA4CD95DF30D62A4EC61)@Sendable () async -> Testing.Test
//  signature_documentation
//  > func $s18SchemeFixtureTestsAA5SuitefMp_9generatorfMu_()
//^ reference scip-swift swiftpm SchemeFixtureTests . SchemeFixtureTests#
// ^^^^^ reference scip-swift swift Testing 6.4.2 Suite!
  struct SchemeFixtureTests {
//       ^^^^^^^^^^^^^^^^^^ definition scip-swift swiftpm SchemeFixtureTests . SchemeFixtureTests#
//                          kind Struct
//                          display_name SchemeFixtureTests.SchemeFixtureTests
//                          signature_documentation
//                          > @Suite("SchemeFixture exercises every category end-to-end") struct SchemeFixtureTests
//       ^^^^^^^^^^^^^^^^^^ definition scip-swift swiftpm SchemeFixtureTests . SchemeFixtureTests#init().
//                          kind Constructor
//                          display_name SchemeFixtureTests.SchemeFixtureTests.init() -> SchemeFixtureTests.SchemeFixtureTests
//                          signature_documentation
//                          > init()
//  ⌄ enclosing_range_start scip-swift swiftpm SchemeFixtureTests . SchemeFixtureTests#exerciseCategories().
    @Test("overloads, operators, extensions, and Unicode identifiers behave")
//  ^ definition local _
//    kind Parameter
//    display_name _
//    enclosing_symbol scip-swift swiftpm SchemeFixtureTests . SchemeFixtureTests#$s18SchemeFixtureTestsAAV18exerciseCategories4TestfMp_16b98945a684f99f28fMu_().
//  ^ reference scip-swift swift Swift 6.4.2 Actor#
//  ^ reference scip-swift swift Swift 6.4.2 Array#init().
//  ^ reference scip-swift swift Swift 6.4.2 Void#
//  ^ reference scip-swift swift Testing 6.4.2 SourceLocation#
//  ^ reference scip-swift swift Testing 6.4.2 Test#
//  ^ reference scip-swift swift Testing 6.4.2 Testing/
//  ^ reference scip-swift swift _Concurrency 6.4.2 _Concurrency/
//  ^ reference scip-swift swiftpm SchemeFixtureTests . SchemeFixtureTests#
//  ^ reference scip-swift swiftpm SchemeFixtureTests . SchemeFixtureTests#$s18SchemeFixtureTestsAAV18exerciseCategories4TestfMp_16b98945a684f99f28fMu_().
//  ^ definition scip-swift swiftpm SchemeFixtureTests . SchemeFixtureTests#$s18SchemeFixtureTestsAAV18exerciseCategories4TestfMp_16b98945a684f99f28fMu_().
//    kind StaticMethod
//    display_name static SchemeFixtureTests.SchemeFixtureTests.($s18SchemeFixtureTestsAAV18exerciseCategories4TestfMp_16b98945a684f99f28fMu_ in _CB367A20D500AA4CD95DF30D62A4EC61)@Sendable () async throws -> ()
//    signature_documentation
//    > static func $s18SchemeFixtureTestsAAV18exerciseCategories4TestfMp_16b98945a684f99f28fMu_()
//  ^ reference scip-swift swiftpm SchemeFixtureTests . SchemeFixtureTests#$s18SchemeFixtureTestsAAV18exerciseCategories4TestfMp_25generatorb98945a684f99f28fMu_().
//  ^ definition scip-swift swiftpm SchemeFixtureTests . SchemeFixtureTests#$s18SchemeFixtureTestsAAV18exerciseCategories4TestfMp_25generatorb98945a684f99f28fMu_().
//    kind StaticMethod
//    display_name static SchemeFixtureTests.SchemeFixtureTests.($s18SchemeFixtureTestsAAV18exerciseCategories4TestfMp_25generatorb98945a684f99f28fMu_ in _CB367A20D500AA4CD95DF30D62A4EC61)@Sendable () async -> Testing.Test
//    signature_documentation
//    > static func $s18SchemeFixtureTestsAAV18exerciseCategories4TestfMp_25generatorb98945a684f99f28fMu_()
//  ^ definition scip-swift swiftpm SchemeFixtureTests . SchemeFixtureTests#$s18SchemeFixtureTestsAAV18exerciseCategories4TestfMp_33testContentRecordb98945a684f99f28fMu_.
//    kind StaticProperty
//    display_name static SchemeFixtureTests.SchemeFixtureTests.($s18SchemeFixtureTestsAAV18exerciseCategories4TestfMp_33testContentRecordb98945a684f99f28fMu_ in _CB367A20D500AA4CD95DF30D62A4EC61) : (kind: Swift.UInt32, reserved1: Swift.UInt32, accessor: @convention(c) (Swift.UnsafeMutableRawPointer, Swift.UnsafeRawPointer, Swift.UnsafeRawPointer?, Swift.UInt) -> Swift.Bool, context: Swift.UInt, reserved2: Swift.UInt)
//    signature_documentation
//    > static var $s18SchemeFixtureTestsAAV18exerciseCategories4TestfMp_33testContentRecordb98945a684f99f28fMu_
//  ^ reference scip-swift swiftpm SchemeFixtureTests . SchemeFixtureTests#exerciseCategories().
//  ^ reference scip-swift swiftpm SchemeFixtureTests . SchemeFixtureTests#init().
//   ^^^^ reference scip-swift swift Testing 6.4.2 Test!
    func exerciseCategories() {
//       ^^^^^^^^^^^^^^^^^^ definition scip-swift swiftpm SchemeFixtureTests . SchemeFixtureTests#exerciseCategories().
//                          kind Method
//                          display_name SchemeFixtureTests.SchemeFixtureTests.exerciseCategories() -> ()
//                          signature_documentation
//                          > @Test("overloads, operators, extensions, and Unicode identifiers behave") func exerciseCategories()
      let vector = Vec(x: 1, y: 2)
//                 ^^^ reference scip-swift swiftpm SchemeFixture . Vec#
//                 ^^^ reference scip-swift swiftpm SchemeFixture . Vec#init().
      let scalar = Vec(scalar: 3)
//                 ^^^ reference scip-swift swiftpm SchemeFixture . Vec#
//                 ^^^ reference scip-swift swiftpm SchemeFixture . Vec#init(+1).
  
      #expect(vector + scalar == Vec(x: 4, y: 5))
//    ^ reference scip-swift swift Swift 6.4.2 Array#init().
//    ^ reference scip-swift swift Testing 6.4.2 SourceLocation#
//    ^ reference scip-swift swift Testing 6.4.2 Testing/
//    ^ reference scip-swift swiftpm SchemeFixture . Vec#
//    ^ reference scip-swift swiftpm SchemeFixture . Vec#+().
//    ^ reference scip-swift swiftpm SchemeFixture . Vec#`==`().
//    ^ reference scip-swift swiftpm SchemeFixture . Vec#init().
//     ^^^^^^ reference scip-swift swift Testing 6.4.2 expect!
//                   ^ reference scip-swift swiftpm SchemeFixture . Vec#+().
//                            ^^ reference scip-swift swiftpm SchemeFixture . Vec#`==`().
//                               ^^^ reference scip-swift swiftpm SchemeFixture . Vec#
//                               ^^^ reference scip-swift swiftpm SchemeFixture . Vec#init().
      #expect(parse("7") == 7)
//    ^ reference scip-swift swift Swift 6.4.2 Array#init().
//    ^ reference scip-swift swift Swift 6.4.2 Int#`==`().
//    ^ reference scip-swift swift Testing 6.4.2 SourceLocation#
//    ^ reference scip-swift swift Testing 6.4.2 Testing/
//    ^ reference scip-swift swiftpm SchemeFixture . parse().
//     ^^^^^^ reference scip-swift swift Testing 6.4.2 expect!
//            ^^^^^ reference scip-swift swiftpm SchemeFixture . parse().
//                       ^^ reference scip-swift swift Swift 6.4.2 Int#`==`().
      #expect(parse(7) == "7")
//    ^ reference scip-swift swift Swift 6.4.2 Array#init().
//    ^ reference scip-swift swift Swift 6.4.2 String#`==`().
//    ^ reference scip-swift swift Testing 6.4.2 SourceLocation#
//    ^ reference scip-swift swift Testing 6.4.2 Testing/
//    ^ reference scip-swift swiftpm SchemeFixture . parse(+1).
//     ^^^^^^ reference scip-swift swift Testing 6.4.2 expect!
//            ^^^^^ reference scip-swift swiftpm SchemeFixture . parse(+1).
//                     ^^ reference scip-swift swift Swift 6.4.2 String#`==`().
      #expect(vector.length() > 0)
//    ^ reference scip-swift swift Swift 6.4.2 Array#init().
//    ^ reference scip-swift swift Swift 6.4.2 Comparable#`>`().
//    ^ reference scip-swift swift Testing 6.4.2 SourceLocation#
//    ^ reference scip-swift swift Testing 6.4.2 Testing/
//    ^ reference scip-swift swiftpm SchemeFixture . Vec#length().
//     ^^^^^^ reference scip-swift swift Testing 6.4.2 expect!
//                   ^^^^^^ reference scip-swift swiftpm SchemeFixture . Vec#length().
//                            ^ reference scip-swift swift Swift 6.4.2 Comparable#`>`().
      #expect(vector.manhattanLength == 3)
//    ^ reference scip-swift swift Swift 6.4.2 Array#init().
//    ^ reference scip-swift swift Swift 6.4.2 Int#`==`().
//    ^ reference scip-swift swift Testing 6.4.2 SourceLocation#
//    ^ reference scip-swift swift Testing 6.4.2 Testing/
//    ^ reference scip-swift swiftpm SchemeFixtureExt . SchemeFixture/Vec#manhattanLength.
//     ^^^^^^ reference scip-swift swift Testing 6.4.2 expect!
//                   ^^^^^^^^^^^^^^^ reference scip-swift swiftpm SchemeFixtureExt . SchemeFixture/Vec#manhattanLength.
//                                   ^^ reference scip-swift swift Swift 6.4.2 Int#`==`().
      #expect(Box(content: vector).describe() == "box")
//    ^ reference scip-swift swift Swift 6.4.2 Array#init().
//    ^ reference scip-swift swift Swift 6.4.2 String#`==`().
//    ^ reference scip-swift swift Testing 6.4.2 SourceLocation#
//    ^ reference scip-swift swift Testing 6.4.2 Testing/
//    ^ reference scip-swift swiftpm SchemeFixture . Box#
//    ^ reference scip-swift swiftpm SchemeFixture . Box#init().
//    ^ reference scip-swift swiftpm SchemeFixtureExt . SchemeFixture/Box#describe().
//     ^^^^^^ reference scip-swift swift Testing 6.4.2 expect!
//            ^^^ reference scip-swift swiftpm SchemeFixture . Box#
//            ^^^ reference scip-swift swiftpm SchemeFixture . Box#init().
//                                 ^^^^^^^^ reference scip-swift swiftpm SchemeFixtureExt . SchemeFixture/Box#describe().
//                                            ^^ reference scip-swift swift Swift 6.4.2 String#`==`().
      #expect(Box(content: vector).unwrap() == vector)
//    ^ reference scip-swift swift Swift 6.4.2 Array#init().
//    ^ reference scip-swift swift Testing 6.4.2 SourceLocation#
//    ^ reference scip-swift swift Testing 6.4.2 Testing/
//    ^ reference scip-swift swiftpm SchemeFixture . Box#
//    ^ reference scip-swift swiftpm SchemeFixture . Box#init().
//    ^ reference scip-swift swiftpm SchemeFixture . Box#unwrap().
//    ^ reference scip-swift swiftpm SchemeFixture . Vec#`==`().
//     ^^^^^^ reference scip-swift swift Testing 6.4.2 expect!
//            ^^^ reference scip-swift swiftpm SchemeFixture . Box#
//            ^^^ reference scip-swift swiftpm SchemeFixture . Box#init().
//                                 ^^^^^^ reference scip-swift swiftpm SchemeFixture . Box#unwrap().
//                                          ^^ reference scip-swift swiftpm SchemeFixture . Vec#`==`().
      #expect("hey".schemeShout() == "HEY!")
//    ^ reference scip-swift swift Swift 6.4.2 Array#init().
//    ^ reference scip-swift swift Swift 6.4.2 String#`==`().
//    ^ reference scip-swift swift Testing 6.4.2 SourceLocation#
//    ^ reference scip-swift swift Testing 6.4.2 Testing/
//    ^ reference scip-swift swiftpm SchemeFixtureExt . Swift/String#schemeShout().
//     ^^^^^^ reference scip-swift swift Testing 6.4.2 expect!
//                  ^^^^^^^^^^^ reference scip-swift swiftpm SchemeFixtureExt . Swift/String#schemeShout().
//                                ^^ reference scip-swift swift Swift 6.4.2 String#`==`().
      #expect(vector[0] == 1)
//    ^ reference scip-swift swift Swift 6.4.2 Array#init().
//    ^ reference scip-swift swift Swift 6.4.2 Int#`==`().
//    ^ reference scip-swift swift Testing 6.4.2 SourceLocation#
//    ^ reference scip-swift swift Testing 6.4.2 Testing/
//    ^ reference scip-swift swiftpm SchemeFixture . Vec#subscript().
//     ^^^^^^ reference scip-swift swift Testing 6.4.2 expect!
//                  ^ reference scip-swift swiftpm SchemeFixture . Vec#subscript().
//                      ^^ reference scip-swift swift Swift 6.4.2 Int#`==`().
      #expect(conditionallyCompiled())
//    ^ reference scip-swift swift Swift 6.4.2 Array#init().
//    ^ reference scip-swift swift Testing 6.4.2 SourceLocation#
//    ^ reference scip-swift swift Testing 6.4.2 Testing/
//    ^ reference scip-swift swiftpm SchemeFixture . conditionallyCompiled().
//     ^^^^^^ reference scip-swift swift Testing 6.4.2 expect!
//            ^^^^^^^^^^^^^^^^^^^^^ reference scip-swift swiftpm SchemeFixture . conditionallyCompiled().
      #expect(Spectrum.red != Spectrum.blue)
//    ^ reference scip-swift swift Swift 6.4.2 Array#init().
//    ^ reference scip-swift swift Swift 6.4.2 Equatable#`!=`().
//    ^ reference scip-swift swift Testing 6.4.2 SourceLocation#
//    ^ reference scip-swift swift Testing 6.4.2 Testing/
//    ^ reference scip-swift swiftpm SchemeFixture . Spectrum#
//    ^ reference scip-swift swiftpm SchemeFixture . Spectrum#blue.
//    ^ reference scip-swift swiftpm SchemeFixture . Spectrum#red.
//     ^^^^^^ reference scip-swift swift Testing 6.4.2 expect!
//            ^^^^^^^^ reference scip-swift swiftpm SchemeFixture . Spectrum#
//                     ^^^ reference scip-swift swiftpm SchemeFixture . Spectrum#red.
//                         ^^ reference scip-swift swift Swift 6.4.2 Equatable#`!=`().
//                            ^^^^^^^^ reference scip-swift swiftpm SchemeFixture . Spectrum#
//                                     ^^^^ reference scip-swift swiftpm SchemeFixture . Spectrum#blue.
  
      let poster = Poster()
//                 ^^^^^^ reference scip-swift swiftpm SchemeFixture . Poster#
//                 ^^^^^^ reference scip-swift swiftpm SchemeFixture . Poster#init().
      poster.label = "demo"
//           ^^^^^ reference scip-swift swiftpm SchemeFixture . Poster#label.
      #expect(poster.draw() == "poster(demo)")
//    ^ reference scip-swift swift Swift 6.4.2 Array#init().
//    ^ reference scip-swift swift Swift 6.4.2 String#`==`().
//    ^ reference scip-swift swift Testing 6.4.2 SourceLocation#
//    ^ reference scip-swift swift Testing 6.4.2 Testing/
//    ^ reference scip-swift swiftpm SchemeFixture . Poster#draw().
//     ^^^^^^ reference scip-swift swift Testing 6.4.2 expect!
//                   ^^^^ reference scip-swift swiftpm SchemeFixture . Poster#draw().
//                          ^^ reference scip-swift swift Swift 6.4.2 String#`==`().
  
      let observed = Observed()
//                   ^^^^^^^^ reference scip-swift swiftpm SchemeFixture . Observed#
//                   ^^^^^^^^ reference scip-swift swiftpm SchemeFixture . Observed#init().
      observed.computed = 5
//             ^^^^^^^^ reference scip-swift swiftpm SchemeFixture . Observed#computed.
      observed.watched = 6
//             ^^^^^^^ reference scip-swift swiftpm SchemeFixture . Observed#watched.
      #expect(observed.computed == 5 && observed.prepared)
//    ^ reference scip-swift swift Swift 6.4.2 Array#init().
//    ^ reference scip-swift swift Swift 6.4.2 Bool#`&&`().
//    ^ reference scip-swift swift Swift 6.4.2 Int#`==`().
//    ^ reference scip-swift swift Testing 6.4.2 SourceLocation#
//    ^ reference scip-swift swift Testing 6.4.2 Testing/
//    ^ reference scip-swift swiftpm SchemeFixture . Observed#computed.
//    ^ reference scip-swift swiftpm SchemeFixture . Observed#prepared.
//     ^^^^^^ reference scip-swift swift Testing 6.4.2 expect!
//                     ^^^^^^^^ reference scip-swift swiftpm SchemeFixture . Observed#computed.
//                              ^^ reference scip-swift swift Swift 6.4.2 Int#`==`().
//                                   ^^ reference scip-swift swift Swift 6.4.2 Bool#`&&`().
//                                               ^^^^^^^^ reference scip-swift swiftpm SchemeFixture . Observed#prepared.
  
      #expect(🚀 == "rocket")
//    ^ reference scip-swift swift Swift 6.4.2 Array#init().
//    ^ reference scip-swift swift Swift 6.4.2 String#`==`().
//    ^ reference scip-swift swift Testing 6.4.2 SourceLocation#
//    ^ reference scip-swift swift Testing 6.4.2 Testing/
//    ^ reference scip-swift swiftpm SchemeFixture . `🚀`.
//     ^^^^^^ reference scip-swift swift Testing 6.4.2 expect!
//            ^^^^ reference scip-swift swiftpm SchemeFixture . `🚀`.
//                 ^^ reference scip-swift swift Swift 6.4.2 String#`==`().
      #expect(名前を付ける() == "名前")
//    ^ reference scip-swift swift Swift 6.4.2 Array#init().
//    ^ reference scip-swift swift Swift 6.4.2 String#`==`().
//    ^ reference scip-swift swift Testing 6.4.2 SourceLocation#
//    ^ reference scip-swift swift Testing 6.4.2 Testing/
//    ^ reference scip-swift swiftpm SchemeFixture . `名前を付ける`().
//     ^^^^^^ reference scip-swift swift Testing 6.4.2 expect!
//            ^^^^^^^^^^^^^^^^^^ reference scip-swift swiftpm SchemeFixture . `名前を付ける`().
//                                 ^^ reference scip-swift swift Swift 6.4.2 String#`==`().
      #expect(flagSequence.contains("🇻🇳"))
//    ^ reference scip-swift swift Foundation 6.4.2 Swift/StringProtocol#contains().
//    ^ reference scip-swift swift Swift 6.4.2 Array#init().
//    ^ reference scip-swift swift Testing 6.4.2 SourceLocation#
//    ^ reference scip-swift swift Testing 6.4.2 Testing/
//    ^ reference scip-swift swiftpm SchemeFixture . flagSequence.
//     ^^^^^^ reference scip-swift swift Testing 6.4.2 expect!
//            ^^^^^^^^^^^^ reference scip-swift swiftpm SchemeFixture . flagSequence.
//                         ^^^^^^^^ reference scip-swift swift Foundation 6.4.2 Swift/StringProtocol#contains().
  
      let point: Point = vector
//               ^^^^^ reference scip-swift swiftpm SchemeFixture . Point#
      #expect(point.x == 1)
//    ^ reference scip-swift swift Swift 6.4.2 Array#init().
//    ^ reference scip-swift swift Swift 6.4.2 Int#`==`().
//    ^ reference scip-swift swift Testing 6.4.2 SourceLocation#
//    ^ reference scip-swift swift Testing 6.4.2 Testing/
//    ^ reference scip-swift swiftpm SchemeFixture . Vec#x.
//     ^^^^^^ reference scip-swift swift Testing 6.4.2 expect!
//                  ^ reference scip-swift swiftpm SchemeFixture . Vec#x.
//                    ^^ reference scip-swift swift Swift 6.4.2 Int#`==`().
    }
//  ⌃ enclosing_range_end scip-swift swiftpm SchemeFixtureTests . SchemeFixtureTests#exerciseCategories().
  }
//⌃ enclosing_range_end scip-swift swiftpm SchemeFixtureTests . SchemeFixtureTests#
  
