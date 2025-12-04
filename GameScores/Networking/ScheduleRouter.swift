//
//  ScheduleRouter.swift
//  GameScores
//
//  Created by Olesia Skydan on 03.12.2025.
//

import Foundation
import SwiftUI

enum ScheduleRouter: URLRequestConvertible {
    
    case getSchedule(time: String)
    
    var endpoint: String {
        switch self {
        case .getSchedule(let time):
            return "/v1/schedule/\(time)"
        }
    }
    
    var method: String {
        switch self {
        case .getSchedule:
            return "GET"
        }
    }
        
    func makeURLRequest() throws -> URLRequest {
        guard let components = URLComponents(string: APIConfig.baseURL + endpoint) else {
            throw NetworkError.invalidURL
        }
        
        switch self {
        case .getSchedule:
            break
        }
        
        guard let url = components.url else {
            throw NetworkError.invalidURL
        }
        
        var request = URLRequest(url: url)
        request.httpMethod = method
        return request
    }
}
