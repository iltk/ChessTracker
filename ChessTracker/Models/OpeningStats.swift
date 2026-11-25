//
//  OpeningStats.swift
//  ChessTracker
//
//  Created by Illia on 2026-11-23.
//

import Foundation

/// Stats for one opening family: one row on the Openings tab.
struct OpeningStats: Identifiable {
    let family: String
    var games = 0
    var wins = 0
    var draws = 0
    var losses = 0

    /// score  in percent, wher a win is 1 point, a draw 0.5, a loss 0
    var score: Double {
        if games == 0 {
            return 0
        }
        return (Double(wins) + 0.5 * Double(draws)) / Double(games) * 100
    }
    
    /// true when there are too few games for the score to mean much
    var isLowSample: Bool {
        games < 5
    }

    ///sisnce each fimaliy appears once used as id
    var id: String { family }
}
