//
//   UserProfile.swift
//  MovieBox
//
//  Created by Huzaifa Ahmed on 13/07/2026.
//

import Foundation
import SwiftUI
import Combine

class UserProfile: ObservableObject {
    @Published var userName: String {
        didSet {
            UserDefaults.standard.set(userName, forKey: "userName")
        }
    }
    
    @Published var profileImageData: Data? {
        didSet {
            UserDefaults.standard.set(profileImageData, forKey: "profileImageData")
            updateCachedImage()
        }
    }
    
    // ✅ Cached, ek hi baar decode hoti hai — har render pe nahi
    @Published private(set) var profileImage: Image = Image(systemName: "person.circle.fill")
    
    init() {
        self.userName = UserDefaults.standard.string(forKey: "userName") ?? "Movie Lover"
        self.profileImageData = UserDefaults.standard.data(forKey: "profileImageData")
        updateCachedImage()
    }
    
    private func updateCachedImage() {
        if let data = profileImageData, let uiImage = UIImage(data: data) {
            profileImage = Image(uiImage: uiImage)
        } else {
            profileImage = Image(systemName: "person.circle.fill")
        }
    }
    
    // ✅ Naye photo ko save karne se pehle resize + compress karein
    func setProfileImage(from data: Data) {
        DispatchQueue.global(qos: .userInitiated).async {
            guard let uiImage = UIImage(data: data) else { return }
            
            let targetSize = CGSize(width: 300, height: 300)
            let resized = uiImage.resized(to: targetSize)
            let compressedData = resized.jpegData(compressionQuality: 0.8)
            
            DispatchQueue.main.async {
                self.profileImageData = compressedData
            }
        }
    }
}

extension UIImage {
    func resized(to targetSize: CGSize) -> UIImage {
        let renderer = UIGraphicsImageRenderer(size: targetSize)
        return renderer.image { _ in
            self.draw(in: CGRect(origin: .zero, size: targetSize))
        }
    }
}
