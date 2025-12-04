//
//  ScheduleService+DateFormatting.swift
//  GameScores
//
//  Created by Olesia Skyda on 03.12.2025.
//

import Foundation

extension ScheduleService {
    func formatDate(_ date: Date) -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = "dd.MM HH:mm"
        formatter.locale = Locale(identifier: "en_US_POSIX")
        return formatter.string(from: date)
    }
}
