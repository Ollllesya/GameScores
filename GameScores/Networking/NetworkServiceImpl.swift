//
//  NetworkServiceImpl.swift
//  GameScores
//
//  Created by Olesia Skydan on 03.12.2025.
//

import Foundation

final class NetworkServiceImpl: BaseNetworkService<ScheduleRouter>, NetworkService {

    func getSchedule(time: String) async throws -> SсheduleModel {
        let router = ScheduleRouter.getSchedule(time: time)
        let response = try await request(SсheduleModel.self, router: router)
        return response
    }
}
