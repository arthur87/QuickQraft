// The Swift Programming Language
// https://docs.swift.org/swift-book

import CoreImage
import UIKit

public class QuickQraft {
    public static func image(_ input: String, correctionLevel: String = "H") -> UIImage {
        let inputData = input.data(using: .utf8)!
        let qrFilter = CIFilter(name: "CIQRCodeGenerator",
                                parameters: ["inputMessage": inputData,
                                             "inputCorrectionLevel": correctionLevel])
        let ciImage = qrFilter!.outputImage!
        
        let sizeTransform = CGAffineTransform(scaleX: 10, y: 10)
        let scaledCiImage = ciImage.transformed(by: sizeTransform)
        
        let context = CIContext()
        let qrCgImage = context.createCGImage(scaledCiImage, from: scaledCiImage.extent)!
        return UIImage(cgImage: qrCgImage)
    }
}