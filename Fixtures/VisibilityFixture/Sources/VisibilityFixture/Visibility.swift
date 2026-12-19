open class OpenClass {
  public init() {}
  open func openMethod() {}
}

public struct PublicStruct {
  public var publicProperty = 1
  public private(set) var privatelySet = 2
  var defaultProperty = 3
  public var computed: Int { 5 }
  public internal(set) var explicitAccessors: Int {
    get { 6 }
    set {}
  }
  public subscript(index: Int) -> Int { index }
  public static func == (left: PublicStruct, right: PublicStruct) -> Bool { true }
  private var privateProperty = 4
  fileprivate func fileprivateMethod(parameter: Int) -> Int {
    let localValue = parameter
    return localValue
  }
}

package struct PackageStruct {}

struct DefaultStruct {
  public func publicMethodOfInternal() {}
}

private struct PrivateStruct {
  func defaultMethodOfPrivate() {}
}

public protocol PublicProtocol {
  associatedtype Element
  func publicRequirement()
}

protocol DefaultProtocol {
  func defaultRequirement()
}

public enum PublicEnum {
  case publicCase
  func defaultEnumMethod() {}
}

private enum PrivateEnum {
  case privateCase
}

public func functionWithNestedType() {
  struct NestedInFunction {
    func nestedMethod() {}
  }
}

extension PublicStruct {
  func defaultExtensionMethod() {}
}

public extension PublicStruct {
  func publicExtensionMethod() {}
  internal func internalInPublicExtension() {}
}

private extension PublicStruct {
  func privateExtensionMethod() {}
}

public typealias PublicAlias = Int

@_spi(Testing) public func spiFunction() {}

public func publicFunction() {}

func defaultFunction() {}
