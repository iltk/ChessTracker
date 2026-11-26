//
//  OpeningsViewModel.swift
//  ChessTracker
//
//  Created by Illia on 2026-11-25.
//



import Foundation
import Observation

/// holds the filter and builds the rows
@Observable
final class OpeningsViewModel {
    var filter = GameFilter()
    var sort = SortOption.mostGames

    /// for shows row of  filter the games, then group them into openings
    func rows(from games: [Game]) -> [OpeningStats] {
            let filtered = OpeningStatsCalculator.filter(games: games, filter: filter)
            let stats = OpeningStatsCalculator.openingStats(games: filtered)
            return OpeningStatsCalculator.sorted(stats: stats, by: sort)  
    }
    
    /// The summary card numbers for the filtered games.
    func summary(from games: [Game]) -> SummaryStats {
        let filtered = OpeningStatsCalculator.filter(games: games, filter: filter)
        return OpeningStatsCalculator.summary(games: filtered)
    }
}
