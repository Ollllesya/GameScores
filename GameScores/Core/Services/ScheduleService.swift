//
//  ScheduleService.swift
//  GameScores
//
//  Created by Olesia Skydan on 03.12.2025.
//

import Foundation

final class ScheduleService: ScheduleServiceProtocol {
    
    private let time: String = "now"
    
    private let networkService: NetworkService
    
    init(networkService: NetworkService = NetworkServiceImpl()) {
        self.networkService = networkService
    }
    
    func fetchSchedule() async throws -> ScheduleTabsData {
        let dto = try await networkService.getSchedule(time: time)
        
        let allGames = dto.gameWeek.flatMap { $0.games }
        
        let uiGames = allGames.map { game in
            let homeScoreToShow: Int?
            if let homeScore = game.homeTeam.score, homeScore >= 4 {
                homeScoreToShow = homeScore
            } else {
                homeScoreToShow = nil
            }

            let awayScoreToShow: Int?
            if let awayScore = game.awayTeam.score, awayScore >= 4 {
                awayScoreToShow = awayScore
            } else {
                awayScoreToShow = nil
            }
            
            return GameRowViewData(
                id: game.id,
                dateText: formatDate(game.startTimeUTC),
                homeTeamName: game.homeTeam.commonName.commonNameDefault,
                awayTeamName: game.awayTeam.commonName.commonNameDefault,
                homeScore: homeScoreToShow,
                awayScore: awayScoreToShow,
                homeLogoURL: URL(string: game.homeTeam.logo),
                awayLogoURL: URL(string: game.awayTeam.logo),
                arenaName: game.venue.venueDefault,
                status: game.gameState
            )
        }
        
        let futureStatuses: [GameState] = [.fut, .pre, .crit, .live]
        let finalStatuses:  [GameState] = [.off, .finalState]
        
        let futureGames = uiGames.filter { futureStatuses.contains($0.status) }
        let finalGames  = uiGames.filter { finalStatuses.contains($0.status) }
        
        return ScheduleTabsData(
            futureGames: futureGames,
            finalGames: finalGames
        )
    }
}
