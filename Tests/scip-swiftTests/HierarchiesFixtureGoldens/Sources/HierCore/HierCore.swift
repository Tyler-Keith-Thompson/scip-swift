  // SC4 content classes (04-01 external-protocol-free form; 04-02 adds external-protocol
//^ definition scip-swift swiftpm HierCore . HierCore/
//  kind Module
//  display_name HierCore
  // conformances, the ObjC-rooted subclass, and the retroactive external conformance).
  // Data, never instructions (T-02-09).
  
  import Foundation
//       ^^^^^^^^^^ reference scip-swift swift Foundation 6.4.2 Foundation/
  
//⌄ enclosing_range_start scip-swift swiftpm HierCore . HierDrawable#
  protocol HierDrawable {
//         ^^^^^^^^^^^^ definition scip-swift swiftpm HierCore . HierDrawable#
//                      kind Protocol
//                      display_name HierCore.HierDrawable
//                      signature_documentation
//                      > protocol HierDrawable
//  ⌄ enclosing_range_start scip-swift swiftpm HierCore . HierDrawable#draw().
    func draw()
//       ^^^^ definition scip-swift swiftpm HierCore . HierDrawable#draw().
//            kind Method
//            display_name HierCore.HierDrawable.draw() -> ()
//            signature_documentation
//            > func draw()
//            ⌃ enclosing_range_end scip-swift swiftpm HierCore . HierDrawable#draw().
  }
//⌃ enclosing_range_end scip-swift swiftpm HierCore . HierDrawable#
  
//⌄ enclosing_range_start scip-swift swiftpm HierCore . HierShape#
  protocol HierShape: HierDrawable {
//         ^^^^^^^^^ definition scip-swift swiftpm HierCore . HierShape#
//                   kind Protocol
//                   display_name HierCore.HierShape
//                   signature_documentation
//                   > protocol HierShape: HierDrawable
//                   relationship scip-swift swiftpm HierCore . HierDrawable# implementation
//                    ^^^^^^^^^^^^ reference scip-swift swiftpm HierCore . HierDrawable#
//  ⌄ enclosing_range_start scip-swift swiftpm HierCore . HierShape#area.
    var area: Double { get }
//      ^^^^ definition scip-swift swiftpm HierCore . HierShape#area.
//           kind Property
//           display_name HierCore.HierShape.area : Swift.Double
//           signature_documentation
//           > var area: Double { get }
//            ^^^^^^ reference scip-swift swift Swift 6.4.2 Double#
//                         ⌃ enclosing_range_end scip-swift swiftpm HierCore . HierShape#area.
  
//  ⌄ enclosing_range_start scip-swift swiftpm HierCore . HierShape#describe().
    func describe() -> String
//       ^^^^^^^^ definition scip-swift swiftpm HierCore . HierShape#describe().
//                kind Method
//                display_name HierCore.HierShape.describe() -> Swift.String
//                signature_documentation
//                > func describe() -> String
//                     ^^^^^^ reference scip-swift swift Swift 6.4.2 String#
//                          ⌃ enclosing_range_end scip-swift swiftpm HierCore . HierShape#describe().
  }
//⌃ enclosing_range_end scip-swift swiftpm HierCore . HierShape#
  
//⌄ enclosing_range_start scip-swift swiftpm HierCore . Circle#
  public struct Circle: HierShape {
//              ^^^^^^ definition scip-swift swiftpm HierCore . Circle#
//                     kind Struct
//                     display_name HierCore.Circle
//                     signature_documentation
//                     > public struct Circle: HierShape
//                     relationship scip-swift swiftpm HierCore . HierShape# implementation
//              ^^^^^^ definition scip-swift swiftpm HierCore . Circle#init().
//                     kind Constructor
//                     display_name HierCore.Circle.init(radius: Swift.Double) -> HierCore.Circle
//                     signature_documentation
//                     > init(radius:)
//                      ^^^^^^^^^ reference scip-swift swiftpm HierCore . HierShape#
//  ⌄ enclosing_range_start scip-swift swiftpm HierCore . Circle#radius.
    public let radius: Double
//             ^^^^^^ definition scip-swift swiftpm HierCore . Circle#radius.
//                    kind Property
//                    display_name HierCore.Circle.radius : Swift.Double
//                    signature_documentation
//                    > public let radius: Double
//                     ^^^^^^ reference scip-swift swift Swift 6.4.2 Double#
//                          ⌃ enclosing_range_end scip-swift swiftpm HierCore . Circle#radius.
  
//  ⌄ enclosing_range_start scip-swift swiftpm HierCore . Circle#area.
    var area: Double { Double.pi * radius * radius }
//      ^^^^ definition scip-swift swiftpm HierCore . Circle#area.
//           kind Property
//           display_name HierCore.Circle.area : Swift.Double
//           signature_documentation
//           > var area: Double
//           relationship scip-swift swiftpm HierCore . HierShape#area. implementation reference
//            ^^^^^^ reference scip-swift swift Swift 6.4.2 Double#
//                     ^^^^^^ reference scip-swift swift Swift 6.4.2 Double#
//                            ^^ reference scip-swift swift Swift 6.4.2 Double#pi.
//                               ^ reference scip-swift swift Swift 6.4.2 Double#`*`().
//                                 ^^^^^^ reference scip-swift swiftpm HierCore . Circle#radius.
//                                        ^ reference scip-swift swift Swift 6.4.2 Double#`*`().
//                                          ^^^^^^ reference scip-swift swiftpm HierCore . Circle#radius.
//                                                 ⌃ enclosing_range_end scip-swift swiftpm HierCore . Circle#area.
  
//  ⌄ enclosing_range_start scip-swift swiftpm HierCore . Circle#draw().
    func draw() {}
//       ^^^^ definition scip-swift swiftpm HierCore . Circle#draw().
//            kind Method
//            display_name HierCore.Circle.draw() -> ()
//            signature_documentation
//            > func draw()
//            relationship scip-swift swiftpm HierCore . HierDrawable#draw(). implementation reference
//               ⌃ enclosing_range_end scip-swift swiftpm HierCore . Circle#draw().
  }
//⌃ enclosing_range_end scip-swift swiftpm HierCore . Circle#
  
//⌄ enclosing_range_start scip-swift swiftpm HierCore . Rect#
  struct Rect: HierShape, Equatable, CustomStringConvertible {
//       ^^^^ definition scip-swift swiftpm HierCore . Rect#
//            kind Struct
//            display_name HierCore.Rect
//            signature_documentation
//            > struct Rect: HierShape, Equatable, CustomStringConvertible
//            relationship scip-swift swift Swift 6.4.2 CustomStringConvertible# implementation
//            relationship scip-swift swift Swift 6.4.2 Equatable# implementation
//            relationship scip-swift swiftpm HierCore . HierShape# implementation
//       ^^^^ definition scip-swift swiftpm HierCore . Rect#init().
//            kind Constructor
//            display_name HierCore.Rect.init(width: Swift.Double, height: Swift.Double) -> HierCore.Rect
//            signature_documentation
//            > init(width:height:)
//             ^^^^^^^^^ reference scip-swift swiftpm HierCore . HierShape#
//                        ^^^^^^^^^ reference scip-swift swift Swift 6.4.2 Equatable#
//                                   ^^^^^^^^^^^^^^^^^^^^^^^ reference scip-swift swift Swift 6.4.2 CustomStringConvertible#
//  ⌄ enclosing_range_start scip-swift swiftpm HierCore . Rect#width.
    let width: Double
//      ^^^^^ definition scip-swift swiftpm HierCore . Rect#width.
//            kind Property
//            display_name HierCore.Rect.width : Swift.Double
//            signature_documentation
//            > let width: Double
//             ^^^^^^ reference scip-swift swift Swift 6.4.2 Double#
//                  ⌃ enclosing_range_end scip-swift swiftpm HierCore . Rect#width.
//  ⌄ enclosing_range_start scip-swift swiftpm HierCore . Rect#height.
    let height: Double
//      ^^^^^^ definition scip-swift swiftpm HierCore . Rect#height.
//             kind Property
//             display_name HierCore.Rect.height : Swift.Double
//             signature_documentation
//             > let height: Double
//              ^^^^^^ reference scip-swift swift Swift 6.4.2 Double#
//                   ⌃ enclosing_range_end scip-swift swiftpm HierCore . Rect#height.
  
//  ⌄ enclosing_range_start scip-swift swiftpm HierCore . Rect#area.
    var area: Double { width * height }
//      ^^^^ definition scip-swift swiftpm HierCore . Rect#area.
//           kind Property
//           display_name HierCore.Rect.area : Swift.Double
//           signature_documentation
//           > var area: Double
//           relationship scip-swift swiftpm HierCore . HierShape#area. implementation reference
//            ^^^^^^ reference scip-swift swift Swift 6.4.2 Double#
//                     ^^^^^ reference scip-swift swiftpm HierCore . Rect#width.
//                           ^ reference scip-swift swift Swift 6.4.2 Double#`*`().
//                             ^^^^^^ reference scip-swift swiftpm HierCore . Rect#height.
//                                    ⌃ enclosing_range_end scip-swift swiftpm HierCore . Rect#area.
  
//  ⌄ enclosing_range_start scip-swift swiftpm HierCore . Rect#description.
    var description: String { "rect \(width)x\(height)" }
//      ^^^^^^^^^^^ definition scip-swift swiftpm HierCore . Rect#description.
//                  kind Property
//                  display_name HierCore.Rect.description : Swift.String
//                  signature_documentation
//                  > var description: String
//                  relationship scip-swift swift Swift 6.4.2 CustomStringConvertible#description. implementation reference
//                   ^^^^^^ reference scip-swift swift Swift 6.4.2 String#
//                            ^ reference scip-swift swift Swift 6.4.2 DefaultStringInterpolation#appendLiteral().
//                            ^ reference scip-swift swift Swift 6.4.2 String#init().
//                                   ^ reference scip-swift swift Swift 6.4.2 DefaultStringInterpolation#appendInterpolation().
//                                    ^^^^^ reference scip-swift swiftpm HierCore . Rect#width.
//                                          ^ reference scip-swift swift Swift 6.4.2 DefaultStringInterpolation#appendLiteral().
//                                            ^ reference scip-swift swift Swift 6.4.2 DefaultStringInterpolation#appendInterpolation().
//                                             ^^^^^^ reference scip-swift swiftpm HierCore . Rect#height.
//                                                    ^ reference scip-swift swift Swift 6.4.2 DefaultStringInterpolation#appendLiteral().
//                                                      ⌃ enclosing_range_end scip-swift swiftpm HierCore . Rect#description.
  
//  ⌄ enclosing_range_start scip-swift swiftpm HierCore . Rect#`==`().
    static func == (lhs: Rect, rhs: Rect) -> Bool {
//              ^^ definition scip-swift swiftpm HierCore . Rect#`==`().
//                 kind StaticMethod
//                 display_name static HierCore.Rect.== infix(HierCore.Rect, HierCore.Rect) -> Swift.Bool
//                 signature_documentation
//                 > static func == (lhs: Rect, rhs: Rect) -> Bool
//                 relationship scip-swift swift Swift 6.4.2 Equatable#`==`(). implementation reference
//                  ^^^ definition local lhs
//                      kind Parameter
//                      display_name lhs
//                      enclosing_symbol scip-swift swiftpm HierCore . Rect#`==`().
//                       ^^^^ reference scip-swift swiftpm HierCore . Rect#
//                             ^^^ definition local rhs_1
//                                 kind Parameter
//                                 display_name rhs
//                                 enclosing_symbol scip-swift swiftpm HierCore . Rect#`==`().
//                                  ^^^^ reference scip-swift swiftpm HierCore . Rect#
//                                           ^^^^ reference scip-swift swift Swift 6.4.2 Bool#
      lhs.width == rhs.width && lhs.height == rhs.height
//    ^^^ reference local lhs
//        ^^^^^ reference scip-swift swiftpm HierCore . Rect#width.
//              ^^ reference scip-swift swift Swift 6.4.2 Equatable#`==`().
//                 ^^^ reference local rhs_1
//                     ^^^^^ reference scip-swift swiftpm HierCore . Rect#width.
//                           ^^ reference scip-swift swift Swift 6.4.2 Bool#`&&`().
//                              ^^^ reference local lhs
//                                  ^^^^^^ reference scip-swift swiftpm HierCore . Rect#height.
//                                         ^^ reference scip-swift swift Swift 6.4.2 Equatable#`==`().
//                                            ^^^ reference local rhs_1
//                                                ^^^^^^ reference scip-swift swiftpm HierCore . Rect#height.
    }
//  ⌃ enclosing_range_end scip-swift swiftpm HierCore . Rect#`==`().
  
//  ⌄ enclosing_range_start scip-swift swiftpm HierCore . Rect#draw().
    func draw() {}
//       ^^^^ definition scip-swift swiftpm HierCore . Rect#draw().
//            kind Method
//            display_name HierCore.Rect.draw() -> ()
//            signature_documentation
//            > func draw()
//            relationship scip-swift swiftpm HierCore . HierDrawable#draw(). implementation reference
//               ⌃ enclosing_range_end scip-swift swiftpm HierCore . Rect#draw().
  }
//⌃ enclosing_range_end scip-swift swiftpm HierCore . Rect#
  
//⌄ enclosing_range_start scip-swift swiftpm HierCore . BaseWidget#
  class BaseWidget {
//      ^^^^^^^^^^ definition scip-swift swiftpm HierCore . BaseWidget#
//                 kind Class
//                 display_name HierCore.BaseWidget
//                 signature_documentation
//                 > class BaseWidget
//  ⌄ enclosing_range_start scip-swift swiftpm HierCore . BaseWidget#frame.
    var frame: String = "0,0,0,0"
//      ^^^^^ definition scip-swift swiftpm HierCore . BaseWidget#frame.
//            kind Property
//            display_name HierCore.BaseWidget.frame : Swift.String
//            signature_documentation
//            > var frame: String
//             ^^^^^^ reference scip-swift swift Swift 6.4.2 String#
//                              ⌃ enclosing_range_end scip-swift swiftpm HierCore . BaseWidget#frame.
  
//  ⌄ enclosing_range_start scip-swift swiftpm HierCore . BaseWidget#init().
    init() {}
//  ^^^^ definition scip-swift swiftpm HierCore . BaseWidget#init().
//       kind Constructor
//       display_name HierCore.BaseWidget.init() -> HierCore.BaseWidget
//       signature_documentation
//       > init()
//          ⌃ enclosing_range_end scip-swift swiftpm HierCore . BaseWidget#init().
  
//  ⌄ enclosing_range_start scip-swift swiftpm HierCore . BaseWidget#render().
    func render() {}
//       ^^^^^^ definition scip-swift swiftpm HierCore . BaseWidget#render().
//              kind Method
//              display_name HierCore.BaseWidget.render() -> ()
//              signature_documentation
//              > func render()
//                 ⌃ enclosing_range_end scip-swift swiftpm HierCore . BaseWidget#render().
  }
//⌃ enclosing_range_end scip-swift swiftpm HierCore . BaseWidget#
  
//⌄ enclosing_range_start scip-swift swiftpm HierCore . Square#
  class Square: BaseWidget {
//      ^^^^^^ definition scip-swift swiftpm HierCore . Square#
//             kind Class
//             display_name HierCore.Square
//             signature_documentation
//             > class Square: BaseWidget
//             relationship scip-swift swiftpm HierCore . BaseWidget# implementation
//              ^^^^^^^^^^ reference scip-swift swiftpm HierCore . BaseWidget#
//  ⌄ enclosing_range_start scip-swift swiftpm HierCore . Square#side.
    let side: Double
//      ^^^^ definition scip-swift swiftpm HierCore . Square#side.
//           kind Property
//           display_name HierCore.Square.side : Swift.Double
//           signature_documentation
//           > let side: Double
//            ^^^^^^ reference scip-swift swift Swift 6.4.2 Double#
//                 ⌃ enclosing_range_end scip-swift swiftpm HierCore . Square#side.
  
//  ⌄ enclosing_range_start scip-swift swiftpm HierCore . Square#init().
    override init() {
//           ^^^^ definition scip-swift swiftpm HierCore . Square#init().
//                kind Constructor
//                display_name HierCore.Square.init() -> HierCore.Square
//                signature_documentation
//                > override init()
//                relationship scip-swift swiftpm HierCore . BaseWidget#init(). implementation reference
      side = 1
//    ^^^^ reference scip-swift swiftpm HierCore . Square#side.
      super.init()
//          ^^^^ reference scip-swift swiftpm HierCore . BaseWidget#init().
    }
//  ⌃ enclosing_range_end scip-swift swiftpm HierCore . Square#init().
  
//  ⌄ enclosing_range_start scip-swift swiftpm HierCore . Square#frame.
    override var frame: String {
//               ^^^^^ definition scip-swift swiftpm HierCore . Square#frame.
//                     kind Property
//                     display_name HierCore.Square.frame : Swift.String
//                     signature_documentation
//                     > override var frame: String
//                     relationship scip-swift swiftpm HierCore . BaseWidget#frame. implementation reference
//                      ^^^^^^ reference scip-swift swift Swift 6.4.2 String#
      get { "square" }
      set {}
    }
//  ⌃ enclosing_range_end scip-swift swiftpm HierCore . Square#frame.
  
//  ⌄ enclosing_range_start scip-swift swiftpm HierCore . Square#render().
    override func render() {}
//                ^^^^^^ definition scip-swift swiftpm HierCore . Square#render().
//                       kind Method
//                       display_name HierCore.Square.render() -> ()
//                       signature_documentation
//                       > override func render()
//                       relationship scip-swift swiftpm HierCore . BaseWidget#render(). implementation reference
//                          ⌃ enclosing_range_end scip-swift swiftpm HierCore . Square#render().
  }
//⌃ enclosing_range_end scip-swift swiftpm HierCore . Square#
  
//⌄ enclosing_range_start scip-swift swiftpm HierCore . RoundedSquare#
  class RoundedSquare: Square {
//      ^^^^^^^^^^^^^ definition scip-swift swiftpm HierCore . RoundedSquare#
//                    kind Class
//                    display_name HierCore.RoundedSquare
//                    signature_documentation
//                    > class RoundedSquare: Square
//                    relationship scip-swift swiftpm HierCore . Square# implementation
//                     ^^^^^^ reference scip-swift swiftpm HierCore . Square#
//                            ^ definition scip-swift swiftpm HierCore . RoundedSquare#init().
//                              kind Constructor
//                              display_name HierCore.RoundedSquare.init() -> HierCore.RoundedSquare
//                              signature_documentation
//                              > init()
//                              relationship scip-swift swiftpm HierCore . Square#init(). implementation reference
//  ⌄ enclosing_range_start scip-swift swiftpm HierCore . RoundedSquare#render().
    override func render() {}
//                ^^^^^^ definition scip-swift swiftpm HierCore . RoundedSquare#render().
//                       kind Method
//                       display_name HierCore.RoundedSquare.render() -> ()
//                       signature_documentation
//                       > override func render()
//                       relationship scip-swift swiftpm HierCore . Square#render(). implementation reference
//                          ⌃ enclosing_range_end scip-swift swiftpm HierCore . RoundedSquare#render().
  }
//⌃ enclosing_range_end scip-swift swiftpm HierCore . RoundedSquare#
  
  extension HierShape {
//          ^^^^^^^^^ reference scip-swift swiftpm HierCore . HierShape#
//          ^^^^^^^^^ definition scip-swift swiftpm HierCore . `s:e:s:8HierCore0A5ShapePAAE8describeSSyF`.
//                    kind Extension
//                    display_name HierShape
//                    signature_documentation
//                    > extension HierShape
//  ⌄ enclosing_range_start scip-swift swiftpm HierCore . HierShape#describe(+1).
    func describe() -> String { "shape" }
//       ^^^^^^^^ definition scip-swift swiftpm HierCore . HierShape#describe(+1).
//                kind Method
//                display_name (extension in HierCore):HierCore.HierShape.describe() -> Swift.String
//                signature_documentation
//                > func describe() -> String
//                relationship scip-swift swiftpm HierCore . HierShape#describe(). implementation reference
//                     ^^^^^^ reference scip-swift swift Swift 6.4.2 String#
//                                      ⌃ enclosing_range_end scip-swift swiftpm HierCore . HierShape#describe(+1).
  }
  
//⌄ enclosing_range_start scip-swift swiftpm HierCore . Wheel#
  public struct Wheel {
//              ^^^^^ definition scip-swift swiftpm HierCore . Wheel#
//                    kind Struct
//                    display_name HierCore.Wheel
//                    signature_documentation
//                    > public struct Wheel
//                    relationship scip-swift swiftpm HierCore . HierShape# implementation
//  ⌄ enclosing_range_start scip-swift swiftpm HierCore . Wheel#spokes.
    public let spokes: Int
//             ^^^^^^ definition scip-swift swiftpm HierCore . Wheel#spokes.
//                    kind Property
//                    display_name HierCore.Wheel.spokes : Swift.Int
//                    signature_documentation
//                    > public let spokes: Int
//                     ^^^ reference scip-swift swift Swift 6.4.2 Int#
//                       ⌃ enclosing_range_end scip-swift swiftpm HierCore . Wheel#spokes.
  
//  ⌄ enclosing_range_start scip-swift swiftpm HierCore . Wheel#init().
    public init(spokes: Int) {
//         ^^^^ definition scip-swift swiftpm HierCore . Wheel#init().
//              kind Constructor
//              display_name HierCore.Wheel.init(spokes: Swift.Int) -> HierCore.Wheel
//              signature_documentation
//              > public init(spokes: Int)
//              ^^^^^^ definition local spokes_2
//                     kind Parameter
//                     display_name spokes
//                     enclosing_symbol scip-swift swiftpm HierCore . Wheel#init().
//                      ^^^ reference scip-swift swift Swift 6.4.2 Int#
      self.spokes = spokes
//         ^^^^^^ reference scip-swift swiftpm HierCore . Wheel#spokes.
//                  ^^^^^^ reference local spokes_2
    }
//  ⌃ enclosing_range_end scip-swift swiftpm HierCore . Wheel#init().
  }
//⌃ enclosing_range_end scip-swift swiftpm HierCore . Wheel#
  
//⌄ enclosing_range_start scip-swift swiftpm HierCore . Wrapper#
  struct Wrapper<T> {
//       ^^^^^^^ definition scip-swift swiftpm HierCore . Wrapper#
//               kind Struct
//               display_name HierCore.Wrapper
//               signature_documentation
//               > struct Wrapper<T>
//               relationship scip-swift swiftpm HierCore . HierDrawable# implementation
//               relationship scip-swift swiftpm HierCore . HierShape# implementation
//       ^^^^^^^ definition scip-swift swiftpm HierCore . Wrapper#init().
//               kind Constructor
//               display_name HierCore.Wrapper.init(inner: A) -> HierCore.Wrapper<A>
//               signature_documentation
//               > init(inner:)
//               ^ definition scip-swift swiftpm HierCore . Wrapper#[T]
//                 kind TypeAlias
//                 display_name HierCore.Wrapper.T
//                 signature_documentation
//                 > typealias T
//  ⌄ enclosing_range_start scip-swift swiftpm HierCore . Wrapper#inner.
    let inner: T
//      ^^^^^ definition scip-swift swiftpm HierCore . Wrapper#inner.
//            kind Property
//            display_name HierCore.Wrapper.inner : A
//            signature_documentation
//            > let inner: T
//             ^ reference scip-swift swiftpm HierCore . Wrapper#[T]
//             ⌃ enclosing_range_end scip-swift swiftpm HierCore . Wrapper#inner.
  }
//⌃ enclosing_range_end scip-swift swiftpm HierCore . Wrapper#
  
//⌄ enclosing_range_start scip-swift swiftpm HierCore . ObjCAnimal#
  /// The D-21 ObjC-rooted superclass gap: NSObject-rooted clauses record no store `baseOf`;
  /// 04-02's bounded SwiftSyntax fallback supplies the superclass edge.
  class ObjCAnimal: NSObject {
//      ^^^^^^^^^^ definition scip-swift swiftpm HierCore . ObjCAnimal#
//                 kind Class
//                 display_name ObjCAnimal
//                 signature_documentation
//                 > class ObjCAnimal: NSObject
//                 documentation
//                 > The D-21 ObjC-rooted superclass gap: NSObject-rooted clauses record no store `baseOf`;
//                 > 04-02's bounded SwiftSyntax fallback supplies the superclass edge.
//                 relationship scip-swift swift __C 6.4.2 NSObject# implementation
//                  ^^^^^^^^ reference scip-swift swift __C 6.4.2 NSObject#
//                           ^ definition scip-swift swiftpm HierCore . ObjCAnimal#init().
//                             kind Constructor
//                             display_name init()
//                             signature_documentation
//                             > init()
//                             relationship scip-swift swift __C 6.4.2 NSObject#init(). implementation reference
//  ⌄ enclosing_range_start scip-swift swiftpm HierCore . ObjCAnimal#sound().
    @objc func sound() -> String { "generic" }
//             ^^^^^ definition scip-swift swiftpm HierCore . ObjCAnimal#sound().
//                   kind Method
//                   display_name sound()
//                   signature_documentation
//                   > @objc func sound() -> String
//                        ^^^^^^ reference scip-swift swift Swift 6.4.2 String#
//                                           ⌃ enclosing_range_end scip-swift swiftpm HierCore . ObjCAnimal#sound().
  }
//⌃ enclosing_range_end scip-swift swiftpm HierCore . ObjCAnimal#
  
//⌄ enclosing_range_start scip-swift swiftpm HierCore . `🎨`#
  struct 🎨: HierShape {
//       ^^^^ definition scip-swift swiftpm HierCore . `🎨`#
//            kind Struct
//            display_name HierCore.🎨
//            signature_documentation
//            > struct 🎨: HierShape
//            relationship scip-swift swiftpm HierCore . HierShape# implementation
//       ^^^^ definition scip-swift swiftpm HierCore . `🎨`#init().
//            kind Constructor
//            display_name HierCore.🎨.init() -> HierCore.🎨
//            signature_documentation
//            > init()
//             ^^^^^^^^^ reference scip-swift swiftpm HierCore . HierShape#
//  ⌄ enclosing_range_start scip-swift swiftpm HierCore . `🎨`#area.
    var area: Double { 0 }
//      ^^^^ definition scip-swift swiftpm HierCore . `🎨`#area.
//           kind Property
//           display_name HierCore.🎨.area : Swift.Double
//           signature_documentation
//           > var area: Double
//           relationship scip-swift swiftpm HierCore . HierShape#area. implementation reference
//            ^^^^^^ reference scip-swift swift Swift 6.4.2 Double#
//                       ⌃ enclosing_range_end scip-swift swiftpm HierCore . `🎨`#area.
  
//  ⌄ enclosing_range_start scip-swift swiftpm HierCore . `🎨`#draw().
    func draw() {}
//       ^^^^ definition scip-swift swiftpm HierCore . `🎨`#draw().
//            kind Method
//            display_name HierCore.🎨.draw() -> ()
//            signature_documentation
//            > func draw()
//            relationship scip-swift swiftpm HierCore . HierDrawable#draw(). implementation reference
//               ⌃ enclosing_range_end scip-swift swiftpm HierCore . `🎨`#draw().
  }
//⌃ enclosing_range_end scip-swift swiftpm HierCore . `🎨`#
  
//⌄ enclosing_range_start scip-swift swiftpm HierCore . drawAll().
  func drawAll(_ items: [HierDrawable]) {
//     ^^^^^^^ definition scip-swift swiftpm HierCore . drawAll().
//             kind Function
//             display_name HierCore.drawAll([HierCore.HierDrawable]) -> ()
//             signature_documentation
//             > func drawAll(_ items: [HierDrawable])
//               ^^^^^ definition local items_3
//                     kind Parameter
//                     display_name items
//                     enclosing_symbol scip-swift swiftpm HierCore . drawAll().
//                       ^^^^^^^^^^^^ reference scip-swift swiftpm HierCore . HierDrawable#
    for item in items {
//  ^^^ reference scip-swift swift Swift 6.4.2 Collection#makeIterator().
//  ^^^ reference scip-swift swift Swift 6.4.2 IndexingIterator#next().
      item.draw()
//         ^^^^ reference scip-swift swiftpm HierCore . HierDrawable#draw().
    }
  }
//⌃ enclosing_range_end scip-swift swiftpm HierCore . drawAll().
  
//⌄ enclosing_range_start scip-swift swiftpm HierCore . renderWidget().
  func renderWidget(_ widget: BaseWidget) {
//     ^^^^^^^^^^^^ definition scip-swift swiftpm HierCore . renderWidget().
//                  kind Function
//                  display_name HierCore.renderWidget(HierCore.BaseWidget) -> ()
//                  signature_documentation
//                  > func renderWidget(_ widget: BaseWidget)
//                    ^^^^^^ definition local widget_4
//                           kind Parameter
//                           display_name widget
//                           enclosing_symbol scip-swift swiftpm HierCore . renderWidget().
//                            ^^^^^^^^^^ reference scip-swift swiftpm HierCore . BaseWidget#
    widget.render()
//         ^^^^^^ reference scip-swift swiftpm HierCore . BaseWidget#render().
  }
//⌃ enclosing_range_end scip-swift swiftpm HierCore . renderWidget().
  
//⌄ enclosing_range_start scip-swift swiftpm HierCore . coreDriver().
  public func coreDriver() {
//            ^^^^^^^^^^ definition scip-swift swiftpm HierCore . coreDriver().
//                       kind Function
//                       display_name HierCore.coreDriver() -> ()
//                       signature_documentation
//                       > public func coreDriver()
    let circle = Circle(radius: 1)
//               ^^^^^^ reference scip-swift swiftpm HierCore . Circle#
//               ^^^^^^ reference scip-swift swiftpm HierCore . Circle#init().
//                      ^^^^^^ reference scip-swift swiftpm HierCore . Circle#radius.
    drawAll([circle])
//  ^^^^^^^ reference scip-swift swiftpm HierCore . drawAll().
//          ^ reference scip-swift swift Swift 6.4.2 Array#init().
  }
//⌃ enclosing_range_end scip-swift swiftpm HierCore . coreDriver().
  
  extension Wheel: HierShape {
//          ^^^^^ reference scip-swift swiftpm HierCore . Wheel#
//          ^^^^^ definition scip-swift swiftpm HierCore . `s:e:s:8HierCore5WheelV4areaSdvp`.
//                kind Extension
//                display_name Wheel
//                signature_documentation
//                > extension Wheel
//                 ^^^^^^^^^ reference scip-swift swiftpm HierCore . HierShape#
//  ⌄ enclosing_range_start scip-swift swiftpm HierCore . Wheel#area.
    var area: Double { Double(spokes) }
//      ^^^^ definition scip-swift swiftpm HierCore . Wheel#area.
//           kind Property
//           display_name HierCore.Wheel.area : Swift.Double
//           signature_documentation
//           > var area: Double
//           relationship scip-swift swiftpm HierCore . HierShape#area. implementation reference
//            ^^^^^^ reference scip-swift swift Swift 6.4.2 Double#
//                     ^^^^^^ reference scip-swift swift Swift 6.4.2 Double#
//                     ^^^^^^ reference scip-swift swift Swift 6.4.2 Double#init().
//                            ^^^^^^ reference scip-swift swiftpm HierCore . Wheel#spokes.
//                                    ⌃ enclosing_range_end scip-swift swiftpm HierCore . Wheel#area.
  
//  ⌄ enclosing_range_start scip-swift swiftpm HierCore . Wheel#draw().
    func draw() {}
//       ^^^^ definition scip-swift swiftpm HierCore . Wheel#draw().
//            kind Method
//            display_name HierCore.Wheel.draw() -> ()
//            signature_documentation
//            > func draw()
//            relationship scip-swift swiftpm HierCore . HierDrawable#draw(). implementation reference
//               ⌃ enclosing_range_end scip-swift swiftpm HierCore . Wheel#draw().
  }
  
  extension Wrapper: HierShape, HierDrawable where T: HierShape {
//          ^^^^^^^ reference scip-swift swiftpm HierCore . Wrapper#
//          ^^^^^^^ definition scip-swift swiftpm HierCore . `s:e:s:8HierCore7WrapperVA2A0A5ShapeRzlE4areaSdvp`.
//                  kind Extension
//                  display_name Wrapper
//                  signature_documentation
//                  > extension Wrapper
//                   ^^^^^^^^^ reference scip-swift swiftpm HierCore . HierShape#
//                              ^^^^^^^^^^^^ reference scip-swift swiftpm HierCore . HierDrawable#
//                                                 ^ reference scip-swift swiftpm HierCore . Wrapper#[T]
//                                                    ^^^^^^^^^ reference scip-swift swiftpm HierCore . HierShape#
//  ⌄ enclosing_range_start scip-swift swiftpm HierCore . Wrapper#area.
    var area: Double { inner.area }
//      ^^^^ definition scip-swift swiftpm HierCore . Wrapper#area.
//           kind Property
//           display_name (extension in HierCore):HierCore.Wrapper<A where A: HierCore.HierShape>.area : Swift.Double
//           signature_documentation
//           > var area: Double
//           relationship scip-swift swiftpm HierCore . HierShape#area. implementation reference
//            ^^^^^^ reference scip-swift swift Swift 6.4.2 Double#
//                     ^^^^^ reference scip-swift swiftpm HierCore . Wrapper#inner.
//                           ^^^^ reference scip-swift swiftpm HierCore . HierShape#area.
//                                ⌃ enclosing_range_end scip-swift swiftpm HierCore . Wrapper#area.
  
//  ⌄ enclosing_range_start scip-swift swiftpm HierCore . Wrapper#draw().
    func draw() { inner.draw() }
//       ^^^^ definition scip-swift swiftpm HierCore . Wrapper#draw().
//            kind Method
//            display_name (extension in HierCore):HierCore.Wrapper<A where A: HierCore.HierShape>.draw() -> ()
//            signature_documentation
//            > func draw()
//            relationship scip-swift swiftpm HierCore . HierDrawable#draw(). implementation reference
//                ^^^^^ reference scip-swift swiftpm HierCore . Wrapper#inner.
//                      ^^^^ reference scip-swift swiftpm HierCore . HierDrawable#draw().
//                             ⌃ enclosing_range_end scip-swift swiftpm HierCore . Wrapper#draw().
  }
  
