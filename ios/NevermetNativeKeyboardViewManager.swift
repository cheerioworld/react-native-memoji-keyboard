import Foundation
import UIKit

@available(iOS 13.0, *)
@objc(NevermetNativeKeyboardViewManager)
class NevermetNativeKeyboardViewManager: RCTViewManager {

  override func view() -> NevermetNativeKeyboardViewProxy? {
    return NevermetNativeKeyboardViewProxy()
  }

  @objc override static func requiresMainQueueSetup() -> Bool {
    return false
  }
}

