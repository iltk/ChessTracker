//
//  OpeningStatsCalculator.swift
//  ChessTracker
//
//  Created by Illia on 2026-11-23.
//

import Foundation

/// works out opening statistics from saved games
enum OpeningStatsCalculator {
    
    
    /// keeps only the games that match the filter
    static func filter(games: [Game], filter: GameFilter) -> [Game] {
        var result: [Game] = []

        for game in games {
            //  skip games of another time/speed
            if filter.timeControl != .all && game.timeClass.rawValue != filter.timeControl.rawValue {
                continue
            }
            // skip games played with the other colour,
            if filter.color != .both && game.color.rawValue != filter.color.rawValue {
                continue
            }
            //  skip casual games 
            if filter.ratedOnly && !game.rated {
                continue
            }
            result.append(game)
        }

        return result
    }
    

    /// Groups games by opening family and counts them groups by most played first
    static func openingStats(games: [Game]) -> [OpeningStats] {
        var result: [OpeningStats] = []
        
        for game in games {
            // Find this family's row, or add a new one
            let index: Int
            if let found = result.firstIndex(where: { stats in stats.family == game.openingFamily }) {
                index = found
            }
            else{
                result.append(OpeningStats(family: game.openingFamily))
                index = result.count - 1
            }
            // Count the game and its result
            result[index].games += 1
            switch game.result {
            case .win:
                result[index].wins += 1
            case .draw:
                result[index].draws += 1
            case .loss:
                result[index].losses += 1
            }
        }


        // sort by most played first
        result.sort(by: { a, b in a.games > b.games })
        return result
    }
}
