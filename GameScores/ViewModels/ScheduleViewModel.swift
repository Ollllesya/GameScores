//
//  ScheduleViewModel.swift
//  GameScores
//
//  Created by Olesia Skydan on 03.12.2025.
//

import SwiftUI
import Foundation
internal import Combine


final class ScheduleViewModel: ObservableObject {
    @Published private(set) var state: ScreenState = .loading
    
    @Published private(set) var futureGames: [GameRowViewData] = []
    @Published private(set) var finalGames: [GameRowViewData] = []
    
    private let service: ScheduleServiceProtocol
    
    init(service: ScheduleServiceProtocol = ScheduleService()) {
        self.service = service
    }
    
    func loadSchedule() async {
        state = .loading
        
        do {
            let tabsData = try await service.fetchSchedule()
            
            futureGames = tabsData.futureGames
            finalGames  = tabsData.finalGames
            
            if futureGames.isEmpty && finalGames.isEmpty {
                state = .empty
            } else {
                state = .loaded
            }
        } catch {
            state = .error(error.localizedDescription)
        }
    }
}
