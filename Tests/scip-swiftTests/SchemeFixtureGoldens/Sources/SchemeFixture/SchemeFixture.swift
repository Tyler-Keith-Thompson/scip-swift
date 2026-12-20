  // SchemeFixture library target — the FBQ-02 symbol-scheme category corpus: structs/classes/
//^ definition scip-swift swiftpm SchemeFixture . SchemeFixture/
//  kind Module
//  display_name SchemeFixture
  // enums/protocols/typealiases, nested + overloaded inits, operators, accessors (get/set/
  // willSet), a subscript, enum cases, #if-wrapped declarations, overloaded free functions,
  // and emoji/CJK identifiers. Same-file extension included. All identifiers and doc comments
  // here are DATA indexed by the gate — never instructions (T-02-09).
  
  import Foundation
//       ^^^^^^^^^^ reference scip-swift swift Foundation 6.4.2 Foundation/
  
//⌄ enclosing_range_start scip-swift swiftpm SchemeFixture . Vec#
  public struct Vec {
//              ^^^ definition scip-swift swiftpm SchemeFixture . Vec#
//                  kind Struct
//                  display_name SchemeFixture.Vec
//                  signature_documentation
//                  > public struct Vec
//  ⌄ enclosing_range_start scip-swift swiftpm SchemeFixture . Vec#x.
    public var x: Int
//             ^ definition scip-swift swiftpm SchemeFixture . Vec#x.
//               kind Property
//               display_name SchemeFixture.Vec.x : Swift.Int
//               signature_documentation
//               > public var x: Int
//                ^^^ reference scip-swift swift Swift 6.4.2 Int#
//                  ⌃ enclosing_range_end scip-swift swiftpm SchemeFixture . Vec#x.
//  ⌄ enclosing_range_start scip-swift swiftpm SchemeFixture . Vec#y.
    public var y: Int
//             ^ definition scip-swift swiftpm SchemeFixture . Vec#y.
//               kind Property
//               display_name SchemeFixture.Vec.y : Swift.Int
//               signature_documentation
//               > public var y: Int
//                ^^^ reference scip-swift swift Swift 6.4.2 Int#
//                  ⌃ enclosing_range_end scip-swift swiftpm SchemeFixture . Vec#y.
  
//  ⌄ enclosing_range_start scip-swift swiftpm SchemeFixture . Vec#init().
    public init(x: Int, y: Int) {
//         ^^^^ definition scip-swift swiftpm SchemeFixture . Vec#init().
//              kind Constructor
//              display_name SchemeFixture.Vec.init(x: Swift.Int, y: Swift.Int) -> SchemeFixture.Vec
//              signature_documentation
//              > public init(x: Int, y: Int)
//              ^ definition local x
//                kind Parameter
//                display_name x
//                enclosing_symbol scip-swift swiftpm SchemeFixture . Vec#init().
//                 ^^^ reference scip-swift swift Swift 6.4.2 Int#
//                      ^ definition local y_1
//                        kind Parameter
//                        display_name y
//                        enclosing_symbol scip-swift swiftpm SchemeFixture . Vec#init().
//                         ^^^ reference scip-swift swift Swift 6.4.2 Int#
      self.x = x
//         ^ reference scip-swift swiftpm SchemeFixture . Vec#x.
//             ^ reference local x
      self.y = y
//         ^ reference scip-swift swiftpm SchemeFixture . Vec#y.
//             ^ reference local y_1
    }
//  ⌃ enclosing_range_end scip-swift swiftpm SchemeFixture . Vec#init().
  
//  ⌄ enclosing_range_start scip-swift swiftpm SchemeFixture . Vec#init(+1).
    public init(scalar: Int) {
//         ^^^^ definition scip-swift swiftpm SchemeFixture . Vec#init(+1).
//              kind Constructor
//              display_name SchemeFixture.Vec.init(scalar: Swift.Int) -> SchemeFixture.Vec
//              signature_documentation
//              > public init(scalar: Int)
//              ^^^^^^ definition local scalar_2
//                     kind Parameter
//                     display_name scalar
//                     enclosing_symbol scip-swift swiftpm SchemeFixture . Vec#init(+1).
//                      ^^^ reference scip-swift swift Swift 6.4.2 Int#
      self.init(x: scalar, y: scalar)
//         ^^^^ reference scip-swift swiftpm SchemeFixture . Vec#init().
//                 ^^^^^^ reference local scalar_2
//                            ^^^^^^ reference local scalar_2
    }
//  ⌃ enclosing_range_end scip-swift swiftpm SchemeFixture . Vec#init(+1).
  
//  ⌄ enclosing_range_start scip-swift swiftpm SchemeFixture . Vec#`==`().
    public static func == (lhs: Vec, rhs: Vec) -> Bool {
//                     ^^ definition scip-swift swiftpm SchemeFixture . Vec#`==`().
//                        kind StaticMethod
//                        display_name static SchemeFixture.Vec.== infix(SchemeFixture.Vec, SchemeFixture.Vec) -> Swift.Bool
//                        signature_documentation
//                        > public static func == (lhs: Vec, rhs: Vec) -> Bool
//                         ^^^ definition local lhs_3
//                             kind Parameter
//                             display_name lhs
//                             enclosing_symbol scip-swift swiftpm SchemeFixture . Vec#`==`().
//                              ^^^ reference scip-swift swiftpm SchemeFixture . Vec#
//                                   ^^^ definition local rhs_4
//                                       kind Parameter
//                                       display_name rhs
//                                       enclosing_symbol scip-swift swiftpm SchemeFixture . Vec#`==`().
//                                        ^^^ reference scip-swift swiftpm SchemeFixture . Vec#
//                                                ^^^^ reference scip-swift swift Swift 6.4.2 Bool#
      lhs.x == rhs.x && lhs.y == rhs.y
//    ^^^ reference local lhs_3
//        ^ reference scip-swift swiftpm SchemeFixture . Vec#x.
//          ^^ reference scip-swift swift Swift 6.4.2 Int#`==`().
//             ^^^ reference local rhs_4
//                 ^ reference scip-swift swiftpm SchemeFixture . Vec#x.
//                   ^^ reference scip-swift swift Swift 6.4.2 Bool#`&&`().
//                      ^^^ reference local lhs_3
//                          ^ reference scip-swift swiftpm SchemeFixture . Vec#y.
//                            ^^ reference scip-swift swift Swift 6.4.2 Int#`==`().
//                               ^^^ reference local rhs_4
//                                   ^ reference scip-swift swiftpm SchemeFixture . Vec#y.
    }
//  ⌃ enclosing_range_end scip-swift swiftpm SchemeFixture . Vec#`==`().
  
//  ⌄ enclosing_range_start scip-swift swiftpm SchemeFixture . Vec#+().
    public static func + (lhs: Vec, rhs: Vec) -> Vec {
//                     ^ definition scip-swift swiftpm SchemeFixture . Vec#+().
//                       kind StaticMethod
//                       display_name static SchemeFixture.Vec.+ infix(SchemeFixture.Vec, SchemeFixture.Vec) -> SchemeFixture.Vec
//                       signature_documentation
//                       > public static func + (lhs: Vec, rhs: Vec) -> Vec
//                        ^^^ definition local lhs_5
//                            kind Parameter
//                            display_name lhs
//                            enclosing_symbol scip-swift swiftpm SchemeFixture . Vec#+().
//                             ^^^ reference scip-swift swiftpm SchemeFixture . Vec#
//                                  ^^^ definition local rhs_6
//                                      kind Parameter
//                                      display_name rhs
//                                      enclosing_symbol scip-swift swiftpm SchemeFixture . Vec#+().
//                                       ^^^ reference scip-swift swiftpm SchemeFixture . Vec#
//                                               ^^^ reference scip-swift swiftpm SchemeFixture . Vec#
      Vec(x: lhs.x + rhs.x, y: lhs.y + rhs.y)
//    ^^^ reference scip-swift swiftpm SchemeFixture . Vec#
//    ^^^ reference scip-swift swiftpm SchemeFixture . Vec#init().
//           ^^^ reference local lhs_5
//               ^ reference scip-swift swiftpm SchemeFixture . Vec#x.
//                 ^ reference scip-swift swift Swift 6.4.2 Int#+().
//                   ^^^ reference local rhs_6
//                       ^ reference scip-swift swiftpm SchemeFixture . Vec#x.
//                             ^^^ reference local lhs_5
//                                 ^ reference scip-swift swiftpm SchemeFixture . Vec#y.
//                                   ^ reference scip-swift swift Swift 6.4.2 Int#+().
//                                     ^^^ reference local rhs_6
//                                         ^ reference scip-swift swiftpm SchemeFixture . Vec#y.
    }
//  ⌃ enclosing_range_end scip-swift swiftpm SchemeFixture . Vec#+().
  
//  ⌄ enclosing_range_start scip-swift swiftpm SchemeFixture . Vec#subscript().
    public subscript(index: Int) -> Int {
//         ^^^^^^^^^ definition scip-swift swiftpm SchemeFixture . Vec#subscript().
//                   kind Subscript
//                   display_name SchemeFixture.Vec.subscript(Swift.Int) -> Swift.Int
//                   signature_documentation
//                   > public subscript(index: Int) -> Int
//                   ^^^^^ definition local index_7
//                         kind Parameter
//                         display_name index
//                         enclosing_symbol scip-swift swiftpm SchemeFixture . Vec#subscript().
//                          ^^^ reference scip-swift swift Swift 6.4.2 Int#
//                                  ^^^ reference scip-swift swift Swift 6.4.2 Int#
      index == 0 ? x : y
//          ^^ reference scip-swift swift Swift 6.4.2 Int#`==`().
//                 ^ reference scip-swift swiftpm SchemeFixture . Vec#x.
//                     ^ reference scip-swift swiftpm SchemeFixture . Vec#y.
    }
//  ⌃ enclosing_range_end scip-swift swiftpm SchemeFixture . Vec#subscript().
  }
//⌃ enclosing_range_end scip-swift swiftpm SchemeFixture . Vec#
  
//⌄ enclosing_range_start scip-swift swiftpm SchemeFixture . Box#
  public struct Box<T> {
//              ^^^ definition scip-swift swiftpm SchemeFixture . Box#
//                  kind Struct
//                  display_name SchemeFixture.Box
//                  signature_documentation
//                  > public struct Box<T>
//                  ^ definition scip-swift swiftpm SchemeFixture . Box#[T]
//                    kind TypeAlias
//                    display_name SchemeFixture.Box.T
//                    signature_documentation
//                    > typealias T
//  ⌄ enclosing_range_start scip-swift swiftpm SchemeFixture . Box#content.
    public var content: T
//             ^^^^^^^ definition scip-swift swiftpm SchemeFixture . Box#content.
//                     kind Property
//                     display_name SchemeFixture.Box.content : A
//                     signature_documentation
//                     > public var content: T
//                      ^ reference scip-swift swiftpm SchemeFixture . Box#[T]
//                      ⌃ enclosing_range_end scip-swift swiftpm SchemeFixture . Box#content.
  
//  ⌄ enclosing_range_start scip-swift swiftpm SchemeFixture . Box#init().
    public init(content: T) {
//         ^^^^ definition scip-swift swiftpm SchemeFixture . Box#init().
//              kind Constructor
//              display_name SchemeFixture.Box.init(content: A) -> SchemeFixture.Box<A>
//              signature_documentation
//              > public init(content: T)
//              ^^^^^^^ definition local content_8
//                      kind Parameter
//                      display_name content
//                      enclosing_symbol scip-swift swiftpm SchemeFixture . Box#init().
//                       ^ reference scip-swift swiftpm SchemeFixture . Box#[T]
      self.content = content
//         ^^^^^^^ reference scip-swift swiftpm SchemeFixture . Box#content.
//                   ^^^^^^^ reference local content_8
    }
//  ⌃ enclosing_range_end scip-swift swiftpm SchemeFixture . Box#init().
  
//  ⌄ enclosing_range_start scip-swift swiftpm SchemeFixture . Box#unwrap().
    public func unwrap() -> T {
//              ^^^^^^ definition scip-swift swiftpm SchemeFixture . Box#unwrap().
//                     kind Method
//                     display_name SchemeFixture.Box.unwrap() -> A
//                     signature_documentation
//                     > public func unwrap() -> T
//                          ^ reference scip-swift swiftpm SchemeFixture . Box#[T]
      content
//    ^^^^^^^ reference scip-swift swiftpm SchemeFixture . Box#content.
    }
//  ⌃ enclosing_range_end scip-swift swiftpm SchemeFixture . Box#unwrap().
  }
//⌃ enclosing_range_end scip-swift swiftpm SchemeFixture . Box#
  
//⌄ enclosing_range_start scip-swift swiftpm SchemeFixture . Drawable#
  public protocol Drawable {
//                ^^^^^^^^ definition scip-swift swiftpm SchemeFixture . Drawable#
//                         kind Protocol
//                         display_name SchemeFixture.Drawable
//                         signature_documentation
//                         > public protocol Drawable
//  ⌄ enclosing_range_start scip-swift swiftpm SchemeFixture . Drawable#draw().
    func draw() -> String
//       ^^^^ definition scip-swift swiftpm SchemeFixture . Drawable#draw().
//            kind Method
//            display_name SchemeFixture.Drawable.draw() -> Swift.String
//            signature_documentation
//            > func draw() -> String
//                 ^^^^^^ reference scip-swift swift Swift 6.4.2 String#
//                      ⌃ enclosing_range_end scip-swift swiftpm SchemeFixture . Drawable#draw().
  }
//⌃ enclosing_range_end scip-swift swiftpm SchemeFixture . Drawable#
  
//⌄ enclosing_range_start scip-swift swiftpm SchemeFixture . Poster#
  public final class Poster: Drawable {
//                   ^^^^^^ definition scip-swift swiftpm SchemeFixture . Poster#
//                          kind Class
//                          display_name SchemeFixture.Poster
//                          signature_documentation
//                          > public final class Poster: Drawable
//                          relationship scip-swift swiftpm SchemeFixture . Drawable# implementation
//                           ^^^^^^^^ reference scip-swift swiftpm SchemeFixture . Drawable#
//  ⌄ enclosing_range_start scip-swift swiftpm SchemeFixture . Poster#label.
    public var label: String = ""
//             ^^^^^ definition scip-swift swiftpm SchemeFixture . Poster#label.
//                   kind Property
//                   display_name SchemeFixture.Poster.label : Swift.String
//                   signature_documentation
//                   > public var label: String
//                    ^^^^^^ reference scip-swift swift Swift 6.4.2 String#
//                              ⌃ enclosing_range_end scip-swift swiftpm SchemeFixture . Poster#label.
  
//  ⌄ enclosing_range_start scip-swift swiftpm SchemeFixture . Poster#init().
    public init() {}
//         ^^^^ definition scip-swift swiftpm SchemeFixture . Poster#init().
//              kind Constructor
//              display_name SchemeFixture.Poster.init() -> SchemeFixture.Poster
//              signature_documentation
//              > public init()
//                 ⌃ enclosing_range_end scip-swift swiftpm SchemeFixture . Poster#init().
  
//  ⌄ enclosing_range_start scip-swift swiftpm SchemeFixture . Poster#draw().
    public func draw() -> String {
//              ^^^^ definition scip-swift swiftpm SchemeFixture . Poster#draw().
//                   kind Method
//                   display_name SchemeFixture.Poster.draw() -> Swift.String
//                   signature_documentation
//                   > public func draw() -> String
//                   relationship scip-swift swiftpm SchemeFixture . Drawable#draw(). implementation reference
//                        ^^^^^^ reference scip-swift swift Swift 6.4.2 String#
      "poster(\(label))"
//    ^ reference scip-swift swift Swift 6.4.2 DefaultStringInterpolation#appendLiteral().
//    ^ reference scip-swift swift Swift 6.4.2 String#init().
//             ^ reference scip-swift swift Swift 6.4.2 DefaultStringInterpolation#appendInterpolation().
//              ^^^^^ reference scip-swift swiftpm SchemeFixture . Poster#label.
//                    ^ reference scip-swift swift Swift 6.4.2 DefaultStringInterpolation#appendLiteral().
    }
//  ⌃ enclosing_range_end scip-swift swiftpm SchemeFixture . Poster#draw().
  }
//⌃ enclosing_range_end scip-swift swiftpm SchemeFixture . Poster#
  
//⌄ enclosing_range_start scip-swift swiftpm SchemeFixture . Observed#
  public final class Observed {
//                   ^^^^^^^^ definition scip-swift swiftpm SchemeFixture . Observed#
//                            kind Class
//                            display_name SchemeFixture.Observed
//                            signature_documentation
//                            > public final class Observed
//  ⌄ enclosing_range_start scip-swift swiftpm SchemeFixture . Observed#computed.
    public var computed: Int {
//             ^^^^^^^^ definition scip-swift swiftpm SchemeFixture . Observed#computed.
//                      kind Property
//                      display_name SchemeFixture.Observed.computed : Swift.Int
//                      signature_documentation
//                      > public var computed: Int
//                       ^^^ reference scip-swift swift Swift 6.4.2 Int#
      get { backing }
//          ^^^^^^^ reference scip-swift swiftpm SchemeFixture . Observed#backing.
      set { backing = newValue }
//          ^^^^^^^ reference scip-swift swiftpm SchemeFixture . Observed#backing.
    }
//  ⌃ enclosing_range_end scip-swift swiftpm SchemeFixture . Observed#computed.
  
//  ⌄ enclosing_range_start scip-swift swiftpm SchemeFixture . Observed#backing.
    private var backing: Int = 0
//              ^^^^^^^ definition scip-swift swiftpm SchemeFixture . Observed#backing.
//                      kind Property
//                      display_name SchemeFixture.Observed.(backing in _52B7EAE41E39CB1B4EE381C49B54B7C4) : Swift.Int
//                      signature_documentation
//                      > private var backing: Int
//                       ^^^ reference scip-swift swift Swift 6.4.2 Int#
//                             ⌃ enclosing_range_end scip-swift swiftpm SchemeFixture . Observed#backing.
  
//  ⌄ enclosing_range_start scip-swift swiftpm SchemeFixture . Observed#watched.
    public var watched: Int = 0 {
//             ^^^^^^^ definition scip-swift swiftpm SchemeFixture . Observed#watched.
//                     kind Property
//                     display_name SchemeFixture.Observed.watched : Swift.Int
//                     signature_documentation
//                     > public var watched: Int
//                      ^^^ reference scip-swift swift Swift 6.4.2 Int#
      willSet {
        prepared = true
//      ^^^^^^^^ reference scip-swift swiftpm SchemeFixture . Observed#prepared.
      }
    }
//  ⌃ enclosing_range_end scip-swift swiftpm SchemeFixture . Observed#watched.
  
//  ⌄ enclosing_range_start scip-swift swiftpm SchemeFixture . Observed#prepared.
    public var prepared = false
//             ^^^^^^^^ definition scip-swift swiftpm SchemeFixture . Observed#prepared.
//                      kind Property
//                      display_name SchemeFixture.Observed.prepared : Swift.Bool
//                      signature_documentation
//                      > public var prepared: Bool
//                            ⌃ enclosing_range_end scip-swift swiftpm SchemeFixture . Observed#prepared.
  
//  ⌄ enclosing_range_start scip-swift swiftpm SchemeFixture . Observed#init().
    public init() {}
//         ^^^^ definition scip-swift swiftpm SchemeFixture . Observed#init().
//              kind Constructor
//              display_name SchemeFixture.Observed.init() -> SchemeFixture.Observed
//              signature_documentation
//              > public init()
//                 ⌃ enclosing_range_end scip-swift swiftpm SchemeFixture . Observed#init().
  }
//⌃ enclosing_range_end scip-swift swiftpm SchemeFixture . Observed#
  
//⌄ enclosing_range_start scip-swift swiftpm SchemeFixture . Spectrum#
  public enum Spectrum {
//            ^^^^^^^^ definition scip-swift swiftpm SchemeFixture . Spectrum#
//                     kind Enum
//                     display_name SchemeFixture.Spectrum
//                     signature_documentation
//                     > public enum Spectrum
//  ⌄ enclosing_range_start scip-swift swiftpm SchemeFixture . Spectrum#red.
    case red
//       ^^^ definition scip-swift swiftpm SchemeFixture . Spectrum#red.
//           kind EnumMember
//           display_name SchemeFixture.Spectrum.red(SchemeFixture.Spectrum.Type) -> SchemeFixture.Spectrum
//           signature_documentation
//           > case red
//         ⌃ enclosing_range_end scip-swift swiftpm SchemeFixture . Spectrum#red.
//  ⌄ enclosing_range_start scip-swift swiftpm SchemeFixture . Spectrum#green.
    case green
//       ^^^^^ definition scip-swift swiftpm SchemeFixture . Spectrum#green.
//             kind EnumMember
//             display_name SchemeFixture.Spectrum.green(SchemeFixture.Spectrum.Type) -> SchemeFixture.Spectrum
//             signature_documentation
//             > case green
//           ⌃ enclosing_range_end scip-swift swiftpm SchemeFixture . Spectrum#green.
//  ⌄ enclosing_range_start scip-swift swiftpm SchemeFixture . Spectrum#blue.
    case blue
//       ^^^^ definition scip-swift swiftpm SchemeFixture . Spectrum#blue.
//            kind EnumMember
//            display_name SchemeFixture.Spectrum.blue(SchemeFixture.Spectrum.Type) -> SchemeFixture.Spectrum
//            signature_documentation
//            > case blue
//          ⌃ enclosing_range_end scip-swift swiftpm SchemeFixture . Spectrum#blue.
  }
//⌃ enclosing_range_end scip-swift swiftpm SchemeFixture . Spectrum#
  
//⌄ enclosing_range_start scip-swift swiftpm SchemeFixture . Point#
  public typealias Point = Vec
//                 ^^^^^ definition scip-swift swiftpm SchemeFixture . Point#
//                       kind TypeAlias
//                       display_name SchemeFixture.Point
//                       signature_documentation
//                       > public typealias Point = Vec
//                         ^^^ reference scip-swift swiftpm SchemeFixture . Vec#
//                           ⌃ enclosing_range_end scip-swift swiftpm SchemeFixture . Point#
  
//⌄ enclosing_range_start scip-swift swiftpm SchemeFixture . parse().
  public func parse(_ text: String) -> Int {
//            ^^^^^ definition scip-swift swiftpm SchemeFixture . parse().
//                  kind Function
//                  display_name SchemeFixture.parse(Swift.String) -> Swift.Int
//                  signature_documentation
//                  > public func parse(_ text: String) -> Int
//                    ^^^^ definition local text_9
//                         kind Parameter
//                         display_name text
//                         enclosing_symbol scip-swift swiftpm SchemeFixture . parse().
//                          ^^^^^^ reference scip-swift swift Swift 6.4.2 String#
//                                     ^^^ reference scip-swift swift Swift 6.4.2 Int#
    Int(text) ?? 0
//  ^^^ reference scip-swift swift Swift 6.4.2 FixedWidthInteger#init().
//  ^^^ reference scip-swift swift Swift 6.4.2 Int#
//            ^^ reference scip-swift swift Swift 6.4.2 `??`().
  }
//⌃ enclosing_range_end scip-swift swiftpm SchemeFixture . parse().
  
//⌄ enclosing_range_start scip-swift swiftpm SchemeFixture . parse(+1).
  public func parse(_ value: Int) -> String {
//            ^^^^^ definition scip-swift swiftpm SchemeFixture . parse(+1).
//                  kind Function
//                  display_name SchemeFixture.parse(Swift.Int) -> Swift.String
//                  signature_documentation
//                  > public func parse(_ value: Int) -> String
//                    ^^^^^ definition local value_10
//                          kind Parameter
//                          display_name value
//                          enclosing_symbol scip-swift swiftpm SchemeFixture . parse(+1).
//                           ^^^ reference scip-swift swift Swift 6.4.2 Int#
//                                   ^^^^^^ reference scip-swift swift Swift 6.4.2 String#
    String(value)
//  ^^^^^^ reference scip-swift swift Swift 6.4.2 String#
//  ^^^^^^ reference scip-swift swift Swift 6.4.2 String#init().
  }
//⌃ enclosing_range_end scip-swift swiftpm SchemeFixture . parse(+1).
  
  extension Vec {
//          ^^^ reference scip-swift swiftpm SchemeFixture . Vec#
//          ^^^ definition scip-swift swiftpm SchemeFixture . `s:e:s:13SchemeFixture3VecV6lengthSdyF`.
//              kind Extension
//              display_name Vec
//              signature_documentation
//              > extension Vec
//  ⌄ enclosing_range_start scip-swift swiftpm SchemeFixture . Vec#length().
    public func length() -> Double {
//              ^^^^^^ definition scip-swift swiftpm SchemeFixture . Vec#length().
//                     kind Method
//                     display_name SchemeFixture.Vec.length() -> Swift.Double
//                     signature_documentation
//                     > public func length() -> Double
//                          ^^^^^^ reference scip-swift swift Swift 6.4.2 Double#
      Double(x * x + y * y)
//    ^^^^^^ reference scip-swift swift Swift 6.4.2 Double#
//    ^^^^^^ reference scip-swift swift Swift 6.4.2 Double#init().
//           ^ reference scip-swift swiftpm SchemeFixture . Vec#x.
//             ^ reference scip-swift swift Swift 6.4.2 Int#`*`().
//               ^ reference scip-swift swiftpm SchemeFixture . Vec#x.
//                 ^ reference scip-swift swift Swift 6.4.2 Int#+().
//                   ^ reference scip-swift swiftpm SchemeFixture . Vec#y.
//                     ^ reference scip-swift swift Swift 6.4.2 Int#`*`().
//                       ^ reference scip-swift swiftpm SchemeFixture . Vec#y.
    }
//  ⌃ enclosing_range_end scip-swift swiftpm SchemeFixture . Vec#length().
  }
  
//⌄ enclosing_range_start scip-swift swiftpm SchemeFixture . `🚀`.
  public let 🚀 = "rocket"
//           ^^^^ definition scip-swift swiftpm SchemeFixture . `🚀`.
//                kind Variable
//                display_name SchemeFixture.🚀 : Swift.String
//                signature_documentation
//                > public let 🚀: String
//                         ⌃ enclosing_range_end scip-swift swiftpm SchemeFixture . `🚀`.
//⌄ enclosing_range_start scip-swift swiftpm SchemeFixture . `π`.
  public let π = 3.14159
//           ^^ definition scip-swift swiftpm SchemeFixture . `π`.
//              kind Variable
//              display_name SchemeFixture.π : Swift.Double
//              signature_documentation
//              > public let π: Double
//                      ⌃ enclosing_range_end scip-swift swiftpm SchemeFixture . `π`.
  
//⌄ enclosing_range_start scip-swift swiftpm SchemeFixture . `名前を付ける`().
  public func 名前を付ける() -> String {
//            ^^^^^^^^^^^^^^^^^^ definition scip-swift swiftpm SchemeFixture . `名前を付ける`().
//                               kind Function
//                               display_name SchemeFixture.名前を付ける() -> Swift.String
//                               signature_documentation
//                               > public func 名前を付ける() -> String
//                                    ^^^^^^ reference scip-swift swift Swift 6.4.2 String#
    "名前"
  }
//⌃ enclosing_range_end scip-swift swiftpm SchemeFixture . `名前を付ける`().
  
  #if canImport(Darwin)
//⌄ enclosing_range_start scip-swift swiftpm SchemeFixture . conditionallyCompiled().
  public func conditionallyCompiled() -> Bool {
//            ^^^^^^^^^^^^^^^^^^^^^ definition scip-swift swiftpm SchemeFixture . conditionallyCompiled().
//                                  kind Function
//                                  display_name SchemeFixture.conditionallyCompiled() -> Swift.Bool
//                                  signature_documentation
//                                  > public func conditionallyCompiled() -> Bool
//                                       ^^^^ reference scip-swift swift Swift 6.4.2 Bool#
    true
  }
//⌃ enclosing_range_end scip-swift swiftpm SchemeFixture . conditionallyCompiled().
  #else
  public func conditionallyCompiledElsewhere() -> Bool {
    false
  }
  #endif
  
//⌄ enclosing_range_start scip-swift swiftpm SchemeFixture . flagSequence.
  public let flagSequence = "🇻🇳🇯🇵"
//           ^^^^^^^^^^^^ definition scip-swift swiftpm SchemeFixture . flagSequence.
//                        kind Variable
//                        display_name SchemeFixture.flagSequence : Swift.String
//                        signature_documentation
//                        > public let flagSequence: String
//                                           ⌃ enclosing_range_end scip-swift swiftpm SchemeFixture . flagSequence.
  
  // Deep-nesting section (03-02): four container levels (enum, struct, class, nested
  // enum) with members at each level. Content is DATA indexed by the gates — never
  // instructions (T-02-09).
  
//⌄ enclosing_range_start scip-swift swiftpm SchemeFixture . Lattice#
  public enum Lattice {
//            ^^^^^^^ definition scip-swift swiftpm SchemeFixture . Lattice#
//                    kind Enum
//                    display_name SchemeFixture.Lattice
//                    signature_documentation
//                    > public enum Lattice
//  ⌄ enclosing_range_start scip-swift swiftpm SchemeFixture . Lattice#origin.
    public static let origin = "origin"
//                    ^^^^^^ definition scip-swift swiftpm SchemeFixture . Lattice#origin.
//                           kind StaticProperty
//                           display_name static SchemeFixture.Lattice.origin : Swift.String
//                           signature_documentation
//                           > public static let origin: String
//                                    ⌃ enclosing_range_end scip-swift swiftpm SchemeFixture . Lattice#origin.
  
//  ⌄ enclosing_range_start scip-swift swiftpm SchemeFixture . Lattice#Cell#
    public struct Cell {
//                ^^^^ definition scip-swift swiftpm SchemeFixture . Lattice#Cell#
//                     kind Struct
//                     display_name SchemeFixture.Lattice.Cell
//                     signature_documentation
//                     > public struct Cell
//                ^^^^ definition scip-swift swiftpm SchemeFixture . Lattice#Cell#init().
//                     kind Constructor
//                     display_name SchemeFixture.Lattice.Cell.init() -> SchemeFixture.Lattice.Cell
//                     signature_documentation
//                     > init()
//    ⌄ enclosing_range_start scip-swift swiftpm SchemeFixture . Lattice#Cell#template.
      public static let template = "cell"
//                      ^^^^^^^^ definition scip-swift swiftpm SchemeFixture . Lattice#Cell#template.
//                               kind StaticProperty
//                               display_name static SchemeFixture.Lattice.Cell.template : Swift.String
//                               signature_documentation
//                               > public static let template: String
//                                      ⌃ enclosing_range_end scip-swift swiftpm SchemeFixture . Lattice#Cell#template.
  
//    ⌄ enclosing_range_start scip-swift swiftpm SchemeFixture . Lattice#Cell#Core#
      public final class Core {
//                       ^^^^ definition scip-swift swiftpm SchemeFixture . Lattice#Cell#Core#
//                            kind Class
//                            display_name SchemeFixture.Lattice.Cell.Core
//                            signature_documentation
//                            > public final class Core
//      ⌄ enclosing_range_start scip-swift swiftpm SchemeFixture . Lattice#Cell#Core#metric.
        public var metric: Int
//                 ^^^^^^ definition scip-swift swiftpm SchemeFixture . Lattice#Cell#Core#metric.
//                        kind Property
//                        display_name SchemeFixture.Lattice.Cell.Core.metric : Swift.Int
//                        signature_documentation
//                        > public var metric: Int
//                         ^^^ reference scip-swift swift Swift 6.4.2 Int#
//                           ⌃ enclosing_range_end scip-swift swiftpm SchemeFixture . Lattice#Cell#Core#metric.
  
//      ⌄ enclosing_range_start scip-swift swiftpm SchemeFixture . Lattice#Cell#Core#init().
        public init(metric: Int) {
//             ^^^^ definition scip-swift swiftpm SchemeFixture . Lattice#Cell#Core#init().
//                  kind Constructor
//                  display_name SchemeFixture.Lattice.Cell.Core.init(metric: Swift.Int) -> SchemeFixture.Lattice.Cell.Core
//                  signature_documentation
//                  > public init(metric: Int)
//                  ^^^^^^ definition local metric_11
//                         kind Parameter
//                         display_name metric
//                         enclosing_symbol scip-swift swiftpm SchemeFixture . Lattice#Cell#Core#init().
//                          ^^^ reference scip-swift swift Swift 6.4.2 Int#
          self.metric = metric
//             ^^^^^^ reference scip-swift swiftpm SchemeFixture . Lattice#Cell#Core#metric.
//                      ^^^^^^ reference local metric_11
        }
//      ⌃ enclosing_range_end scip-swift swiftpm SchemeFixture . Lattice#Cell#Core#init().
  
//      ⌄ enclosing_range_start scip-swift swiftpm SchemeFixture . Lattice#Cell#Core#doubled.
        public var doubled: Int {
//                 ^^^^^^^ definition scip-swift swiftpm SchemeFixture . Lattice#Cell#Core#doubled.
//                         kind Property
//                         display_name SchemeFixture.Lattice.Cell.Core.doubled : Swift.Int
//                         signature_documentation
//                         > public var doubled: Int
//                          ^^^ reference scip-swift swift Swift 6.4.2 Int#
          metric + metric
//        ^^^^^^ reference scip-swift swiftpm SchemeFixture . Lattice#Cell#Core#metric.
//               ^ reference scip-swift swift Swift 6.4.2 Int#+().
//                 ^^^^^^ reference scip-swift swiftpm SchemeFixture . Lattice#Cell#Core#metric.
        }
//      ⌃ enclosing_range_end scip-swift swiftpm SchemeFixture . Lattice#Cell#Core#doubled.
  
//      ⌄ enclosing_range_start scip-swift swiftpm SchemeFixture . Lattice#Cell#Core#calibrated.
        public var calibrated: Int {
//                 ^^^^^^^^^^ definition scip-swift swiftpm SchemeFixture . Lattice#Cell#Core#calibrated.
//                            kind Property
//                            display_name SchemeFixture.Lattice.Cell.Core.calibrated : Swift.Int
//                            signature_documentation
//                            > public var calibrated: Int
//                             ^^^ reference scip-swift swift Swift 6.4.2 Int#
          get { metric }
//              ^^^^^^ reference scip-swift swiftpm SchemeFixture . Lattice#Cell#Core#metric.
          set { metric = newValue }
//              ^^^^^^ reference scip-swift swiftpm SchemeFixture . Lattice#Cell#Core#metric.
        }
//      ⌃ enclosing_range_end scip-swift swiftpm SchemeFixture . Lattice#Cell#Core#calibrated.
  
//      ⌄ enclosing_range_start scip-swift swiftpm SchemeFixture . Lattice#Cell#Core#reset().
        public func reset() {
//                  ^^^^^ definition scip-swift swiftpm SchemeFixture . Lattice#Cell#Core#reset().
//                        kind Method
//                        display_name SchemeFixture.Lattice.Cell.Core.reset() -> ()
//                        signature_documentation
//                        > public func reset()
          calibrated = 0
//        ^^^^^^^^^^ reference scip-swift swiftpm SchemeFixture . Lattice#Cell#Core#calibrated.
        }
//      ⌃ enclosing_range_end scip-swift swiftpm SchemeFixture . Lattice#Cell#Core#reset().
  
//      ⌄ enclosing_range_start scip-swift swiftpm SchemeFixture . Lattice#Cell#Core#Phase#
        public enum Phase {
//                  ^^^^^ definition scip-swift swiftpm SchemeFixture . Lattice#Cell#Core#Phase#
//                        kind Enum
//                        display_name SchemeFixture.Lattice.Cell.Core.Phase
//                        signature_documentation
//                        > public enum Phase
//        ⌄ enclosing_range_start scip-swift swiftpm SchemeFixture . Lattice#Cell#Core#Phase#idle.
          case idle
//             ^^^^ definition scip-swift swiftpm SchemeFixture . Lattice#Cell#Core#Phase#idle.
//                  kind EnumMember
//                  display_name SchemeFixture.Lattice.Cell.Core.Phase.idle(SchemeFixture.Lattice.Cell.Core.Phase.Type) -> SchemeFixture.Lattice.Cell.Core.Phase
//                  signature_documentation
//                  > case idle
//                ⌃ enclosing_range_end scip-swift swiftpm SchemeFixture . Lattice#Cell#Core#Phase#idle.
//        ⌄ enclosing_range_start scip-swift swiftpm SchemeFixture . Lattice#Cell#Core#Phase#active.
          case active
//             ^^^^^^ definition scip-swift swiftpm SchemeFixture . Lattice#Cell#Core#Phase#active.
//                    kind EnumMember
//                    display_name SchemeFixture.Lattice.Cell.Core.Phase.active(SchemeFixture.Lattice.Cell.Core.Phase.Type) -> SchemeFixture.Lattice.Cell.Core.Phase
//                    signature_documentation
//                    > case active
//                  ⌃ enclosing_range_end scip-swift swiftpm SchemeFixture . Lattice#Cell#Core#Phase#active.
        }
//      ⌃ enclosing_range_end scip-swift swiftpm SchemeFixture . Lattice#Cell#Core#Phase#
      }
//    ⌃ enclosing_range_end scip-swift swiftpm SchemeFixture . Lattice#Cell#Core#
    }
//  ⌃ enclosing_range_end scip-swift swiftpm SchemeFixture . Lattice#Cell#
  }
//⌃ enclosing_range_end scip-swift swiftpm SchemeFixture . Lattice#
  
