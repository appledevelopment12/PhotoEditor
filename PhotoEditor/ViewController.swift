//
//  ViewController.swift
//  PhotoEditor
//
//  Created by Rohit on 20/11/25.
//

import UIKit
import PhotoEditorSDK


class ViewController: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
    }
    @IBAction func openEditor(_ sender: UIButton) {

        // Load Any Image
        guard let image = UIImage(named: "ganesh") else {
            print("Image not found")
            return
        }

        // Convert to Data
        guard let data = image.jpegData(compressionQuality: 1.0) else { return }

        // Create PhotoAsset
        let photo = Photo(data: data)

        // Create Editor
        let editor = PhotoEditViewController(photoAsset: photo)

        // Set Delegate
        editor.delegate = self

        // Present Editor
        present(editor, animated: true)
    }


}

extension ViewController: PhotoEditViewControllerDelegate {
    func photoEditViewControllerDidFail(_ photoEditViewController: ImglyKit.PhotoEditViewController, error: ImglyKit.PhotoEditorError) {
        print("hii \(error.localizedDescription)")
    }
    

    func photoEditViewControllerDidFinish(_ photoEditViewController: PhotoEditViewController,
                                          result: PhotoEditorResult) {
        
        let data = result.output.data     // Not optional
        if let finalImage = UIImage(data: data) {
            print("Edited image received.")
            UIImageWriteToSavedPhotosAlbum(finalImage, nil, nil, nil)
        }

        photoEditViewController.dismiss(animated: true)
    }

    func photoEditViewControllerDidCancel(_ photoEditViewController: PhotoEditViewController) {
        photoEditViewController.dismiss(animated: true)
    }
}
