import Foundation
import SwiftUI
import UIKit

struct NevermetNativeKeyboardView: View {
  @State private var imageChose: Bool = false
  @State var image: UIImage = UIImage(named: "memojiPlaceholder")!

  @State var onPressed: (([String: Any]) -> Void)

  var body: some View {
    NevermetTextFieldView(image: $image, imageChose: $imageChose, onPressed: $onPressed)
      .frame(width: 0, height: 0)
  }
}
