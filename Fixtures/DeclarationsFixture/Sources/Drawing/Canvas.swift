import Foundation
import Shapes

open class Canvas: NSObject {
  @objc open func draw(_ sender: Any, animated: Bool) {
    redraw()
  }

  func redraw() {}
}

extension Square {
  public func draw(on canvas: Canvas) {
    canvas.draw(self, animated: isLarger(than: Square()))
  }
}

extension String {
  public func shout() -> String { uppercased() }
}
