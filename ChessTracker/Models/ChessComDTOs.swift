//
//  ChessComDTOs.swift
//  ChessTracker
//
//  Created by Illia on 2026-11-22.
//

import Foundation

/// A player's ratings for each time class, from the stats endpoint.
/// A time class is nil if the player has never played it.
struct PlayerStatsDTO: Decodable {
    let chessBullet: ModeStatsDTO?
    let chessBlitz: ModeStatsDTO?
    let chessRapid: ModeStatsDTO?

    /// showing the actual rating for the each subtype
    var ratingSummary: String {
        var parts: [String] = []
        if let bullet = chessBullet {
            parts.append("Bullet \(bullet.last.rating)")
        }
        if let blitz = chessBlitz {
            parts.append("Blitz \(blitz.last.rating)")
        }
        if let rapid = chessRapid {
            parts.append("Rapid \(rapid.last.rating)")
        }
        if parts.isEmpty {
            return "No rated games yet"
        }
        return parts.joined(separator: " · ")
    }
}

///  Only the latest rating is used
struct ModeStatsDTO: Decodable {
    let last: RatingDTO
}

/// single rating value
struct RatingDTO: Decodable {
    let rating: Int
}


/// The list of monthly archive URLs,
struct ArchivesDTO: Decodable {
    let archives: [URL]
}

/// All games from one monthly archive
struct MonthlyGamesDTO: Decodable {
    let games: [GameDTO]
}

/// single game as chess.com sends it.
struct GameDTO: Decodable {
    let url: String
    
    /// The game record in pgn (Portable Game Notation)
    let pgn: String?
    let endTime: Int
    let rated: Bool
    
    /// game speed like bullet rapid etc
    let timeClass: String
    
    /// kind of chess was played where  "chess" is normal chess
    let rules: String

    /// convert it to the game that app uses
    func toGame(for username: String) -> Game? {
        ///if this isn't normal chess, skip it
        if rules != "chess" {
            return nil
        }
        ///Skip games without a game record
        guard let pgn else {
            return nil
        }

        return Game(
            url: url,
            endDate: Date(timeIntervalSince1970: TimeInterval(endTime)),
            timeClass: TimeClass(rawValue: timeClass) ?? .daily,
            rated: rated,
            color: .white,
            result: .loss,
            userRating: 0,
            opponentName: "",
            opponentRating: 0,
            openingFamily: "Unknown",
            openingName: "Unknown",
            pgn: pgn,
            moveCount: 0
        )
    }
}
