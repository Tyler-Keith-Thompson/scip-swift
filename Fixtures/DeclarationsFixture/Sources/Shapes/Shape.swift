public protocol Shape {
  var area: Double { get }
}

extension Shape {
  public func isLarger(than other: some Shape) -> Bool { area > other.area }
}

public struct Square: Shape {
  public let side: Double
  public var corners = 4

  /// A square with sides of `side`.
  public init(side: Double = 1) {
    self.side = side
  }

  public var area: Double {
    side * side
  }

  @discardableResult
  public func scaled<Factor: BinaryFloatingPoint>(
    by factor: Factor
  ) -> Square where Factor: Sendable {
    Square(side: side * Double(factor))
  }
}

public enum Corner {
  case sharp, rounded(radius: Double)
}
