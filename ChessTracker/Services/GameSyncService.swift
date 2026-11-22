//
//  GameSyncService.swift
//  ChessTracker
//
//  Created by Illia on 2026-11-22.
//

import Foundation
import SwiftData
import Observation

/// Downloads games from chess.com and saves them on the device
@Observable
final class GameSyncService {
    let api = ChessComService()

    /// Downloads the newest month of games and saves them.
    func importInitial(username: String, context: ModelContext) async throws -> Int {
        let archives = try await api.fetchArchives(username: username)
        guard let newest = archives.last else {
            return 0
        }

        let dtos = try await api.fetchMonth(newest)
        var saved = 0
        for dto in dtos {
            if let game = dto.toGame(for: username) {
                context.insert(game)
                saved += 1
            }
        }
        try context.save()
        
        /// Returns how many games were saved
        return saved
    }
}
