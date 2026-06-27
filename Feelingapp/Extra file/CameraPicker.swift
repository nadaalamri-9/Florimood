import SwiftUI
import UIKit

struct CameraPicker: UIViewControllerRepresentable {

    @Binding var image: UIImage?
    var sourceType: UIImagePickerController.SourceType = .camera

    func makeUIViewController(context: Context) -> UIImagePickerController {
        let picker = UIImagePickerController()
        picker.sourceType = sourceType
        picker.allowsEditing = true // يخلي اليوزر يقص بنفسه لو يبي
        picker.delegate = context.coordinator
        return picker
    }

    func updateUIViewController(_ uiViewController: UIImagePickerController, context: Context) {}

    func makeCoordinator() -> Coordinator {
        Coordinator(parent: self)
    }

    final class Coordinator: NSObject, UINavigationControllerDelegate, UIImagePickerControllerDelegate {
        let parent: CameraPicker
        init(parent: CameraPicker) { self.parent = parent }

        func imagePickerControllerDidCancel(_ picker: UIImagePickerController) {
            picker.dismiss(animated: true)
        }

        func imagePickerController(_ picker: UIImagePickerController,
                                   didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {

            if let edited = info[.editedImage] as? UIImage {
                // لو اليوزر قص بنفسه
                parent.image = edited.cropToAspectRatio(ratio: 4.0/5.0)
            } else if let original = info[.originalImage] as? UIImage {
                // قص تلقائي 4:5
                parent.image = original.cropToAspectRatio(ratio: 4.0/5.0)
            }

            picker.dismiss(animated: true)
        }
    }
}

// MARK: - Crop Helper (4:5)
extension UIImage {
    func cropToAspectRatio(ratio: CGFloat) -> UIImage {
        let originalRatio = size.width / size.height
        var cropRect = CGRect.zero

        if originalRatio > ratio {
            // قص من العرض
            let newWidth = size.height * ratio
            let xOffset = (size.width - newWidth) / 2
            cropRect = CGRect(x: xOffset, y: 0, width: newWidth, height: size.height)
        } else {
            // قص من الارتفاع
            let newHeight = size.width / ratio
            let yOffset = (size.height - newHeight) / 2
            cropRect = CGRect(x: 0, y: yOffset, width: size.width, height: newHeight)
        }

        guard let cgImage = cgImage?.cropping(to: cropRect) else { return self }
        return UIImage(cgImage: cgImage, scale: scale, orientation: imageOrientation)
    }
}
