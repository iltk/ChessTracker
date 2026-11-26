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
            // skip openings whose name doesn't contain the search text.
            if !filter.searchText.isEmpty && !game.openingFamily.localizedCaseInsensitiveContains(filter.searchText) {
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
    
    /// Score in percent for a list of games: a win counts 1 point, a draw 0.5.
    static func score(games: [Game]) -> Double {
        if games.isEmpty {
            return 0
        }
        var points = 0.0
        for game in games {
            if game.result == .win {
                points += 1
            } else if game.result == .draw {
                points += 0.5
            }
        }
        return points / Double(games.count) * 100
    }

    /// Overall numbers for the summary cards. Games must be sorted newest first.
    static func summary(games: [Game]) -> SummaryStats {
        var whiteGames: [Game] = []
        var blackGames: [Game] = []
        for game in games {
            if game.color == .white {
                whiteGames.append(game)
            } else {
                blackGames.append(game)
            }
        }

        var summary = SummaryStats()
        summary.rating = games.first?.userRating ?? 0   // newest game's rating
        summary.overallScore = score(games: games)
        summary.whiteScore = score(games: whiteGames)
        summary.blackScore = score(games: blackGames)
        return summary
    }
    
    /// Sorts the opening rows. For "lowest score", openings with few games go last.
    static func sorted(stats: [OpeningStats], by option: SortOption) -> [OpeningStats] {
        var result = stats

        if option == .mostGames {
            result.sort(by: { a, b in a.games > b.games })
        } else {
            result.sort(by: { a, b in
                // Openings with enough games come before low-sample ones.
                if a.isLowSample != b.isLowSample {
                    return !a.isLowSample
                }
                // Otherwise, lowest score first.
                return a.score < b.score
            })
        }

        return result
    }
}
