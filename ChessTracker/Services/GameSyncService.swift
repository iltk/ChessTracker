//
//  GameSyncService.swift
//  ChessTracker
//
//  Created by Illia on 2026-11-22.
//

import Foundation
import SwiftData
import Observation
import WidgetKit

/// Downloads games from chess.com and saves them on the device.
@Observable
final class GameSyncService {
    var monthsDone = 0
    var monthsTotal = 0
    var gamesSaved = 0

    let api = ChessComService()
    /// How many of the newest months to import.
    let monthsToImport = 3

    func importInitial(username: String, context: ModelContext) async throws -> Int {
        let archives = try await api.fetchArchives(username: username)
        let newest = Array(archives.suffix(monthsToImport))   // archives are oldest first
        try await importMonths(newest, username: username, context: context)
        updateWidget(context: context)
        return gamesSaved
    }

    /// Downloads the newest month again to get games played since the last import.
    func syncCurrentMonth(username: String, context: ModelContext) async throws {
        let archives = try await api.fetchArchives(username: username)
        guard let newest = archives.last else {
            return
        }
        try await importMonths([newest], username: username, context: context)
        updateWidget(context: context)
    }

    /// Deletes every saved game. Used when switching to another chess.com user.
    func clearAll(context: ModelContext) throws {
        try context.delete(model: Game.self)
        try context.save()
        updateWidget(context: context)
    }

    /// Saves the current rating and score for the widget and asks it to redraw.
    func updateWidget(context: ModelContext) {
        let descriptor = FetchDescriptor<Game>(sortBy: [SortDescriptor(\Game.endDate, order: .reverse)])
        let games = (try? context.fetch(descriptor)) ?? []

        if games.isEmpty {
            WidgetStore.clear()
        } else {
            let summary = OpeningStatsCalculator.summary(games: games)
            WidgetStore.save(WidgetData(rating: summary.rating,
                                        score: Int(summary.overallScore.rounded())))
        }
        WidgetCenter.shared.reloadAllTimelines()
    }

    /// Downloads each month one by one, saves its games and updates the progress.
    private func importMonths(_ urls: [URL], username: String, context: ModelContext) async throws {
        monthsDone = 0
        monthsTotal = urls.count
        gamesSaved = 0

        for url in urls {
            let dtos = try await api.fetchMonth(url)
            for dto in dtos {
                if let game = dto.toGame(for: username) {
                    context.insert(game)
                    gamesSaved += 1
                }
            }
            try context.save()
            monthsDone += 1
        }
    }
}
