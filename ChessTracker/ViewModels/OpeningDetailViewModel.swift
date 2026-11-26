//
//  OpeningDetailViewModel.swift
//  ChessTracker
//
//  Created by Illia on 2026-11-26.
//

import Foundation
import Observation

///  finds one opening's games and score
@Observable
final class OpeningDetailViewModel {

    /// Keeps only the games played with this opening family.
    func games(for family: String, from allGames: [Game]) -> [Game] {
        var result: [Game] = []
        for game in allGames {
            if game.openingFamily == family {
                result.append(game)
            }
        }
        return result
    }

    /// Score in percent for these games.
    func score(of games: [Game]) -> Double {
        OpeningStatsCalculator.score(games: games)
    }
}
