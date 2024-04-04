import Foundation
import UIKit

@objc(NevermetNativeKeyboardViewManager)
class NevermetNativeKeyboardViewManager: RCTViewManager {

  override func view() -> NevermetNativeKeyboardViewProxy? {
    return NevermetNativeKeyboardViewProxy()
  }

  @objc override static func requiresMainQueueSetup() -> Bool {
    return false
  }
}

