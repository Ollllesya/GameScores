//
//  NetworkError.swift
//  GameScores
//
//  Created by Olesia Skydan on 03.12.2025.
//

import Foundation

enum NetworkError: Error {
    case dataConversionFailure(DecodingError)
    case transport(URLError)
    case unknown(Error)
    case invalidResponse
    case requestFailed(statusCode: Int)
    case invalidURL
}
