//
//  Game.swift
//  ChessTracker
//
//  Created by Illia on 2026-11-14.
//

import Foundation
import SwiftData

/// one  finished chess.com game
@Model
final class Game {
    
    /// link to the game on chess.com.
    @Attribute(.unique) var url: String   // uniqe , so importing the same game again updates it
    var endDate: Date
    var timeClass: TimeClass
    var rated: Bool
    var color: PieceColor
    var result: GameResult
    var userRating: Int
    var opponentName: String
    var opponentRating: Int
    /// short name used for grouping, e.g. "Sicilian Defense".
    var openingFamily: String
    /// full name, e.g. "Sicilian Defense Najdorf Variation".
    var openingName: String
    ///  full game record (PGN).
    var pgn: String
    var moveCount: Int

    init(url: String, endDate: Date, timeClass: TimeClass, rated: Bool,
         color: PieceColor, result: GameResult, userRating: Int,
         opponentName: String, opponentRating: Int,
         openingFamily: String, openingName: String, pgn: String, moveCount: Int) {
        self.url = url
        self.endDate = endDate
        self.timeClass = timeClass
        self.rated = rated
        self.color = color
        self.result = result
        self.userRating = userRating
        self.opponentName = opponentName
        self.opponentRating = opponentRating
        self.openingFamily = openingFamily
        self.openingName = openingName
        self.pgn = pgn
        self.moveCount = moveCount
    }
}
