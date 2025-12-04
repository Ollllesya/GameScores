//
//  LogoImageService.swift
//  GameScores
//
//  Created by Olesia Skydan on 03.12.2025.
//

import Foundation
import UIKit
import SVGKit


final class LogoImageService: LogoImageServiceProtocol {
    
    private static let cache = NSCache<NSURL, UIImage>()
    
    func fetchLogo(from url: URL) async throws -> UIImage {
        if let cached = Self.cache.object(forKey: url as NSURL) {
            return cached
        }
        let (data, _) = try await URLSession.shared.data(from: url)
        
        guard let svgImage = SVGKImage(data: data),
              let uiImage = svgImage.uiImage else {
            throw LogoError.invalidSVG
        }
        
        Self.cache.setObject(uiImage, forKey: url as NSURL)
        return uiImage
    }
}
