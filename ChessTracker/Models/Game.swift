//
//  Game.swift
//  ChessTracker
//
//  Created by Illia on 2026-11-14.
//

import Foundation
import SwiftData

/// One finished chess.com game, saved on the device with SwiftData.
@Model
final class Game {
    /// Link to the game on chess.com. Unique, so importing the same game again updates it.
    @Attribute(.unique) var url: String
    /// When the game ended.
    var endDate: Date
    var timeClass: TimeClass
    /// The colour the user played.
    var color: PieceColor
    /// The result for the user.
    var result: GameResult
    var userRating: Int
    var opponentName: String
    var opponentRating: Int
    /// Opening family used for grouping, e.g. "Sicilian Defense".
    var openingFamily: String

    /// Creates a game with all of its values.
    init(url: String, endDate: Date, timeClass: TimeClass,
         color: PieceColor, result: GameResult, userRating: Int,
         opponentName: String, opponentRating: Int, openingFamily: String) {
        self.url = url
        self.endDate = endDate
        self.timeClass = timeClass
        self.color = color
        self.result = result
        self.userRating = userRating
        self.opponentName = opponentName
        self.opponentRating = opponentRating
        self.openingFamily = openingFamily
    }
}
