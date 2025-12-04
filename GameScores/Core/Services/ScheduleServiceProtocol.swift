//
//  ScheduleServiceProtocol.swift
//  GameScores
//
//  Created by Olesia Skydan on 03.12.2025.
//

import Foundation

protocol ScheduleServiceProtocol {
    func fetchSchedule() async throws -> ScheduleTabsData
}
