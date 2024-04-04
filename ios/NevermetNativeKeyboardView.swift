import Foundation
import SwiftUI
import UIKit

// @available(iOS 13.0, *)
// struct NevermetNativeKeyboardView: View {
//   @State private var imageChose: Bool = false
//   @State var image: UIImage = UIImage(named: "memojiPlaceholder")!

//   @State var onPressed: (([String: Any]) -> Void)

//   var body: some View {
//     NevermetTextFieldView(image: $image, imageChose: $imageChose, onPressed: $onPressed)
//       .frame(width: 0, height: 0)
//   }
// }

@available(iOS 13.0, *)
struct NevermetNativeKeyboardView: View {
    @State private var imageChose: Bool = false
    @State var image: UIImage = UIImage(named: "memojiPlaceholder") ?? UIImage()

    @State var onPressed: (([String: Any]) -> Void)

    var body: some View {
        NevermetTextFieldView(image: $image, imageChose: $imageChose, onPressed: $onPressed)
          .frame(width: 0, height: 0)
    }
}
