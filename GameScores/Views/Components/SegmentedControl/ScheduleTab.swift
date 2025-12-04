//
//  ScheduleTab.swift
//  GameScores
//
//  Created by Olesia Skydan on 03.12.2025.
//

import Foundation

enum ScheduleTab: CaseIterable, Identifiable {
    case future
    case final
    
    var id: Self { self }
    
    var title: String {
        switch self {
        case .future:
            return AppStrings.ScheduleTab.firstTab
        case .final:
            return AppStrings.ScheduleTab.secondTab
        }
    }
}
