//
//  Models.swift
//  GameScores
//
//  Created by Olesia Skydan on 03.12.2025.
//

import Foundation

struct SсheduleModel: Codable {
    let nextStartDate, previousStartDate: String
    let gameWeek: [GameWeek]
    let oddsPartners: [OddsPartner]
    let preSeasonStartDate, regularSeasonStartDate, regularSeasonEndDate, playoffEndDate: String
    let numberOfGames: Int
}

struct GameWeek: Codable {
    let date, dayAbbrev: String
    let numberOfGames: Int
    let games: [Game]
}

struct Game: Codable {
    let id, season, gameType: Int
    let venue: Venue
    let neutralSite: Bool
    let startTimeUTC: Date
    let easternUTCOffset: String
    let venueUTCOffset: String
    let venueTimezone: String
    let gameState: GameState
    let gameScheduleState: GameScheduleState
    let tvBroadcasts: [TvBroadcast]?
    let awayTeam: AwayTeam
    let homeTeam: HomeTeam
    let periodDescriptor: PeriodDescriptor?
    let ticketsLink, ticketsLinkFr: String?
    let gameCenterLink: String
}

struct AwayTeam: Codable {
    let id: Int
    let commonName: CommonName
    let placeName: PlaceName
    let placeNameWithPreposition: CommonName
    let abbrev: String
    let logo, darkLogo: String
    let awaySplitSquad: Bool
    let radioLink: String?
    let score: Int?
    let odds: [Odd]?
}

struct CommonName: Codable {
    let commonNameDefault: String
    let fr: String?

    enum CodingKeys: String, CodingKey {
        case commonNameDefault = "default"
        case fr
    }
}

struct Odd: Codable {
    let providerID: Int
    let value: String

    enum CodingKeys: String, CodingKey {
        case providerID = "providerId"
        case value
    }
}

struct PlaceName: Codable {
    let placeNameDefault: String

    enum CodingKeys: String, CodingKey {
        case placeNameDefault = "default"
    }
}

enum GameScheduleState: String, Codable {
    case ok = "OK"
}

enum GameState: String, Codable {
    case fut   = "FUT"
    case pre   = "PRE"
    case crit  = "CRIT"
    case live  = "LIVE"
    case off   = "OFF"
    case finalState = "FINAL"
}

struct HomeTeam: Codable {
    let id: Int
    let commonName, placeName, placeNameWithPreposition: CommonName
    let abbrev: String
    let logo, darkLogo: String
    let homeSplitSquad: Bool
    let radioLink: String?
    let score: Int?
    let odds: [Odd]?
}

struct PeriodDescriptor: Codable {
    let number: Int
    let periodType: PeriodType?
    let maxRegulationPeriods: Int
}

enum PeriodType: Codable {
    case reg
    case ot
    case so
    case unknown(String)

    init(from decoder: Decoder) throws {
        let container = try decoder.singleValueContainer()
        let raw = try container.decode(String.self)
        switch raw {
        case "REG": self = .reg
        case "OT":  self = .ot
        case "SO":  self = .so
        default:    self = .unknown(raw)
        }
    }

    func encode(to encoder: Encoder) throws {
        var container = encoder.singleValueContainer()
        switch self {
        case .reg:           try container.encode("REG")
        case .ot:            try container.encode("OT")
        case .so:            try container.encode("SO")
        case .unknown(let v): try container.encode(v)
        }
    }
}

struct TvBroadcast: Codable {
    let id: Int
    let market: Market
    let countryCode: CountryCode
    let network: String
    let sequenceNumber: Int
}

enum CountryCode: String, Codable {
    case ca = "CA"
    case us = "US"
}

enum Market: String, Codable {
    case a = "A"
    case h = "H"
    case n = "N"
}

struct Venue: Codable {
    let venueDefault: String
    let es, fr: String?

    enum CodingKeys: String, CodingKey {
        case venueDefault = "default"
        case es, fr
    }
}

struct OddsPartner: Codable {
    let partnerID: Int
    let country, name: String
    let imageURL: String
    let siteURL: String
    let bgColor, textColor, accentColor: String

    enum CodingKeys: String, CodingKey {
        case partnerID = "partnerId"
        case country, name
        case imageURL = "imageUrl"
        case siteURL = "siteUrl"
        case bgColor, textColor, accentColor
    }
}
