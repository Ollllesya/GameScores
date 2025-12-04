//
//  TeamLogoViewModel.swift
//  GameScores
//
//  Created by Olesia Skydan on 03.12.2025.
//

import Foundation
import SwiftUI
internal import Combine


final class TeamLogoViewModel: ObservableObject {
    @Published var image: UIImage?
    @Published var isLoading = false
    
    private let service: LogoImageServiceProtocol
    
    init(service: LogoImageServiceProtocol = LogoImageService()) {
        self.service = service
    }
    
    func load(from url: URL?) async {
        guard let url else {
            return
        }
        
        isLoading = true
        do {
            let img = try await service.fetchLogo(from: url)
            self.image = img
        } catch {
            self.image = nil
        }
        isLoading = false
    }
}
