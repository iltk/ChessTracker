//
//  GameEnums.swift
//  ChessTracker
//
//  Created by Illia on 2026-11-14.
//

import Foundation

///  colour the user played in a game.
enum PieceColor: String, Codable, CaseIterable {
    case white
    case black
}

///  result of a game for user
enum GameResult: String, Codable {
    case win
    case draw
    case loss
}

/// chess.com  speed categories
nonisolated enum TimeClass: String, Codable, CaseIterable {
    case bullet
    case blitz
    case rapid
    case daily
}
