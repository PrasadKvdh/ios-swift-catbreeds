//
//  ImageLoader.swift
//  Cat-Demo
//
//  Created by Prasad Kukkala on 4/30/26.
//

import Foundation
import UIKit
import Combine
import SwiftUI

final class ImageLoader: ObservableObject {
    @Published var image: UIImage?
    private var cache = NSCache<NSString, UIImage>()
    
    func loadImage(breedId: String) {
        if let cached = cache.object(forKey: breedId as NSString) {
            image = cached
            return
        }
        
        Network.fetchCatImage(breedId: breedId) { [weak self] results in
            guard let self else {
                return
            }
            
            switch results {
            case .success(let image):
                DispatchQueue.main.async {
                    self.image = image
                }
                self.cache.setObject(image, forKey: breedId as NSString)
            case .failure(let error):
                DispatchQueue.main.async {
                    self.image = nil
                }
                print("Failed to load image for breedId \(breedId):", error)
            }
        }
    }
}
