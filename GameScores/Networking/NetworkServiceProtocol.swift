//
//  NetworkServiceProtocol.swift
//  GameScores
//
//  Created by Olesia Skydan on 03.12.2025.
//

import Foundation

protocol NetworkService {
    func getSchedule(time: String) async throws -> SсheduleModel
}
