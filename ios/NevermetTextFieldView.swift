import Foundation
import SwiftUI
import UIKit

class NevermetMemojiTextField: UITextView {
  override var textInputContextIdentifier: String? { "" }

  override var textInputMode: UITextInputMode? {
    for mode in UITextInputMode.activeInputModes {
      if mode.primaryLanguage == "emoji" {
        return mode
      }
    }
    return nil
  }
}

@available(iOS 13.0, *)
extension NevermetTextFieldView {
  class Coordinator: NSObject, UITextViewDelegate {
    @Binding var image: UIImage
    @Binding var imageChose: Bool

    @Binding private var onPressed: (([String: Any]) -> Void)

    init(image: Binding<UIImage>, imageChose: Binding<Bool>, onPressed: Binding<(([String: Any]) -> Void)>) {
      self._image = image
      self._imageChose = imageChose

      self._onPressed = onPressed
    }

    func textViewDidChange(_ textView: UITextView) {
      textView.attributedText.enumerateAttributes(in: NSMakeRange(0, textView.attributedText.length), options: []) { (attachment, range, _) in
        attachment.values.forEach({ (value) in
          if ((value as? NSTextAttachment) != nil) {
            let textAttachment: NSTextAttachment = value as! NSTextAttachment
            self.image = textAttachment.image!
            textView.isEditable = false
            imageChose = false

            if let imageData = textAttachment.image?.pngData() {
              let base64String = imageData.base64EncodedString()

              onPressed((["data": base64String]))
            }
            return
          }
        })
      }
    }
  }
}

@available(iOS 13.0, *)
struct NevermetTextFieldView: UIViewRepresentable {
  @Binding private var image: UIImage
  @Binding private var imageChose: Bool

  @Binding private var onPressed: (([String: Any]) -> Void)

  private var textView = NevermetMemojiTextField()

  init(image: Binding<UIImage>, imageChose: Binding<Bool>, onPressed: Binding<(([String: Any]) -> Void)>) {
    textView.allowsEditingTextAttributes = true
    textView.clearsOnInsertion = true
    self._image = image
    self._imageChose = imageChose

    self._onPressed = onPressed
  }

  func makeUIView(context: Context) -> NevermetMemojiTextField {
    textView.delegate = context.coordinator
    return textView
  }

  func updateUIView(_ uiView: NevermetMemojiTextField, context: Context) {
  }

  func makeCoordinator() -> NevermetTextFieldView.Coordinator {
    return Coordinator(image: $image, imageChose: $imageChose, onPressed: $onPressed)
  }
}
