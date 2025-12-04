//
//  LogoImageServiceProtocol.swift
//  GameScores
//
//  Created by Olesia Skydan on 03.12.2025.
//

import Foundation
import UIKit

protocol LogoImageServiceProtocol {
    func fetchLogo(from url: URL) async throws -> UIImage
}
