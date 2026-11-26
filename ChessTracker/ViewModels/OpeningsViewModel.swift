//
//  OpeningsViewModel.swift
//  ChessTracker
//
//  Created by Illia on 2026-11-25.
//



import Foundation
import Observation
import SwiftData        

/// holds the filter and builds the rows
@Observable
final class OpeningsViewModel {
    var filter = GameFilter()
    var sort = SortOption.mostGames
    var errorMessage: String?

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
    
    func refresh(username: String, syncService: GameSyncService, context: ModelContext) async {
        errorMessage = nil
        do {
            try await syncService.syncCurrentMonth(username: username, context: context)
        } catch {
            errorMessage = error.localizedDescription
        }
    }
    
    /// Deletes all saved games. Returns true if it worked.
    func switchUser(syncService: GameSyncService, context: ModelContext) -> Bool {
        errorMessage = nil
        do {
            try syncService.clearAll(context: context)
            return true
        } catch {
            errorMessage = error.localizedDescription
            return false
        }
    }
}
