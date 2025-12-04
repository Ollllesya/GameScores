//
//  URLRequestConvertibleProtocol.swift
//  GameScores
//
//  Created by Olesia Skydan on 03.12.2025.
//

import Foundation

protocol URLRequestConvertible {
    func makeURLRequest() throws -> URLRequest
}
