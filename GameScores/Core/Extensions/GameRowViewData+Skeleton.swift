//
//  GameRowViewData+Skeleton.swift
//  GameScores
//
//  Created by Olesia Skydan on 04.12.2025.
//

extension GameRowViewData {
    static var skeleton: GameRowViewData {
        GameRowViewData(
            id: Int.random(in: 0...999_999),
            dateText: "04/12 02:00",
            homeTeamName: "Home team name",
            awayTeamName: "away team name",
            homeScore: nil,
            awayScore: nil,
            homeLogoURL: nil,
            awayLogoURL: nil,
            arenaName: "Centre bell new",
            status: .fut
        )
    }
}

extension Array where Element == GameRowViewData {
    static var skeleton: [GameRowViewData] {
        (0..<10).map { _ in GameRowViewData.skeleton }
    }
}
