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
    
    /// link to the opening on chess.com, the opening name is read from it.
    let eco: String?
    ///represent a single player in game
    let white: PlayerSideDTO
    let black: PlayerSideDTO

    /// chess.com result codes that mean a draw
    static let drawResults = ["agreed", "repetition", "stalemate", "insufficient", "50move", "timevsinsufficient"]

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

        ///find which side is the user
        let player = username.lowercased()
        let isWhite = white.username.lowercased() == player
        let isBlack = black.username.lowercased() == player
        if !isWhite && !isBlack {
            return nil
        }

        let playerSide = isWhite ? white : black
        let opponent = isWhite ? black : white

        // Result from the user's side, assume player lost intially
        var result = GameResult.loss
        if playerSide.result == "win" {
            result = .win
        } else if GameDTO.drawResults.contains(playerSide.result) {
            result = .draw
        }
        
        /// Gets the opening names from chess.com's opening link.
        /// like /openings/Sicilian-Defense-Najdorf-Variation-6.Bg5"
        /// to family "Sicilian Defense", full "Sicilian Defense Najdorf Variation 6.Bg5"
        func openingNames() -> (family: String, full: String) {
            
            guard let eco else {
                return ("Unknown", "Unknown")
            }
            
            // Text after the last api  "/" like Sicilian-Defense-Najdorf-Variation-6.Bg5
            let lastPart = eco.components(separatedBy: "/").last ?? ""
            // split the name into words
            let words = lastPart.components(separatedBy: "-")
            // get first 2 words like Sicilian Defense
            let family = words.prefix(2).joined(separator: " ")
            /// sombine all words tg like Sicilian Defense Najdorf Variation 6.Bg5
            let full = words.joined(separator: " ")
            
            return (family, full)
        }

        let opening = openingNames()

        return Game(
            url: url,
            endDate: Date(timeIntervalSince1970: TimeInterval(endTime)),
            timeClass: TimeClass(rawValue: timeClass) ?? .daily,
            rated: rated,
            color: isWhite ? .white : .black,
            result: result,
            userRating: playerSide.rating,
            opponentName: opponent.username,
            opponentRating: opponent.rating,
            openingFamily: opening.family,
            openingName: opening.full,
            pgn: pgn,
            // pattern, number + dot + space ("1. ", "2. " etc) = one full move
            moveCount: pgn.matches(of: /\d+\.\s/).count,
        )
    }
    
    
}

/// songle player in a game
struct PlayerSideDTO: Decodable {
    let username: String
    let rating: Int
    let result: String
}



