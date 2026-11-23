//
//  OpeningStatsCalculator.swift
//  ChessTracker
//
//  Created by Illia on 2026-11-23.
//

import Foundation

/// works out opening statistics from saved games
enum OpeningStatsCalculator {

    /// Groups games by opening family and counts them groups by most played first
    static func openingStats(games: [Game]) -> [OpeningStats] {
        var result: [OpeningStats] = []

        for game in games {
            
            // check if this family already in the list
            if let index = result.firstIndex(where: { stats in stats.family == game.openingFamily }) {
                result[index].games += 1
            } else {
                result.append(OpeningStats(family: game.openingFamily, games: 1))
            }
        }

        // sort by most played first
        result.sort(by: { a, b in a.games > b.games })
        return result
    }
}
