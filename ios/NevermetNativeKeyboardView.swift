import Foundation
import SwiftUI
import UIKit

@available(iOS 13.0, *)
struct NevermetNativeKeyboardView: View {
    @State var onImageChange: (([String: Any]) -> Void)

    var body: some View {
        NevermetTextFieldView(onImageChange: $onImageChange)
          .frame(width: 0, height: 0)
    }
}
