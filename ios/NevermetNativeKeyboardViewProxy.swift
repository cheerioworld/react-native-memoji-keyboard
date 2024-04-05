import Foundation
import SwiftUI
import UIKit

@available(iOS 13.0, *)
class NevermetNativeKeyboardViewProxy: UIView {
  var returningView: UIView?

  @objc var onImageChange: RCTBubblingEventBlock = {_ in}

  override init(frame: CGRect) {
    super.init(frame: frame)
    let vc = UIHostingController(rootView: NevermetNativeKeyboardView(onImageChange: { [weak self] data in self?.onImageChange(data)}))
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
