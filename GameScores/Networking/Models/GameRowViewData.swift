//
//  GameRowViewData.swift
//  GameScores
//
//  Created by Olesia Skydan on 03.12.2025.
//

import Foundation

struct GameRowViewData: Identifiable {
    let id: Int
    let dateText: String
    let homeTeamName: String
    let awayTeamName: String
    let homeScore: Int?
    let awayScore: Int?
    let homeLogoURL: URL?
    let awayLogoURL: URL?
    let arenaName: String
    let status: GameState       
}
