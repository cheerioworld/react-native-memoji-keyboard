import Foundation
import SwiftUI
import UIKit

class NevermetNativeKeyboardViewProxy: UIView {
  var returningView: UIView?
  @objc var onPressed: RCTBubblingEventBlock = {_ in}

  override init(frame: CGRect) {
    super.init(frame: frame)
    let vc = UIHostingController(rootView: NevermetNativeKeyboardView(onPressed: { [weak self] data in self?.onPressed(data)}))
    vc.view.frame = bounds
    self.addSubview(vc.view)
    self.returningView = vc.view
  }

  required init?(coder: NSCoder) {
    fatalError("init(coder:) has not been implemented")
  }

  override func layoutSubviews() {
    super.layoutSubviews()
    self.returningView?.frame = bounds
  }
}
