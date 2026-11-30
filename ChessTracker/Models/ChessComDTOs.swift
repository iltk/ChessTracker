//
//  ChessComDTOs.swift
//  ChessTracker
//
//  Created by Illia on 2026-11-22.
//

import Foundation

/// The list of monthly archive URLs, oldest first.
struct ArchivesDTO: Decodable {
    let archives: [URL]
}

/// All games from one monthly archive.
struct MonthlyGamesDTO: Decodable {
    let games: [GameDTO]
}

/// One finished game, as chess.com sends it. Only the fields the app uses are listed.
struct GameDTO: Decodable {
    /// Link to the game on chess.com, used as its unique ID.
    let url: String
    /// When the game ended, as seconds since 1 January 1970.
    let endTime: Int
    /// Game speed: "bullet", "blitz", "rapid" or "daily".
    let timeClass: String
    /// "chess" for normal chess; other values are variants like "chess960".
    let rules: String
    /// Link to the opening on chess.com; the opening name is read from it. Can be missing.
    let eco: String?
    let white: PlayerSideDTO
    let black: PlayerSideDTO

    /// chess.com result codes that mean a draw.
    static let drawResults = ["agreed", "repetition", "stalemate", "insufficient", "50move", "timevsinsufficient"]

    /// Converts this game into a `Game` from the user's side.
    /// Returns nil for variants, non-rapid games or games the user didn't play.
    func toGame(for username: String) -> Game? {
        // Skip variants such as chess960.
        if rules != "chess" {
            return nil
        }
        // Only rapid games are kept.
        if timeClass != "rapid" {
            return nil
        }

        // Which side is the user?
        let me = username.lowercased()
        let isWhite = white.username.lowercased() == me
        let isBlack = black.username.lowercased() == me
        if !isWhite && !isBlack {
            return nil
        }

        let playerSide = isWhite ? white : black
        let opponent = isWhite ? black : white

        // Result from the user's side.
        var result = GameResult.loss
        if playerSide.result == "win" {
            result = .win
        } else if GameDTO.drawResults.contains(playerSide.result) {
            result = .draw
        }

        return Game(
            url: url,
            endDate: Date(timeIntervalSince1970: TimeInterval(endTime)),
            timeClass: TimeClass(rawValue: timeClass) ?? .daily,
            color: isWhite ? .white : .black,
            result: result,
            userRating: playerSide.rating,
            opponentName: opponent.username,
            opponentRating: opponent.rating,
            openingFamily: openingFamily()
        )
    }

    /// Gets the opening family from chess.com's opening link.
    /// "…/openings/Sicilian-Defense-Najdorf-Variation-6.Bg5" → "Sicilian Defense"
    func openingFamily() -> String {
        guard let eco else {
            return "Unknown"                                    // game has no opening link
        }
        // Text after the last "/", e.g. "Sicilian-Defense-Najdorf-Variation-6.Bg5"
        let lastPart = eco.components(separatedBy: "/").last ?? ""
        let words = lastPart.components(separatedBy: "-")       // split the name into words
        return words.prefix(2).joined(separator: " ")           // first 2 words, e.g. "Sicilian Defense"
    }
}

/// One player in a game: their name, rating and how the game ended for them.
struct PlayerSideDTO: Decodable {
    let username: String
    let rating: Int
    let result: String
}
