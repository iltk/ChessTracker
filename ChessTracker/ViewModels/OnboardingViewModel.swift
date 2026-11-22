//
//  OnboardingViewModel.swift
//  ChessTracker
//
//  Created by Illia on 2026-11-22.
//

import Foundation
import SwiftData
import Observation

/// Logic for the onboarding screen.
@Observable
final class OnboardingViewModel {
    var username = ""
    var playerSummary: String?
    var errorMessage: String?
    var isLoading = false
    var isImporting = false
    /// How many games the import saved
    var importedCount: Int?

    let api = ChessComService()

    var cleanUsername: String {
        username.trimmingCharacters(in: .whitespaces).lowercased()
    }

    /// Looks up the player on chess.com.
    func findPlayer() async {
        playerSummary = nil
        errorMessage = nil
        isLoading = true
        do {
            let stats = try await api.fetchStats(username: cleanUsername)
            playerSummary = "\(cleanUsername) · \(stats.ratingSummary)"
        } catch {
            errorMessage = error.localizedDescription
        }
        isLoading = false
    }

    /// Imports the player's games and saves them on the device.
    func importGames(syncService: GameSyncService, context: ModelContext) async {
        errorMessage = nil
        isImporting = true
        do {
            importedCount = try await syncService.importInitial(username: cleanUsername, context: context)
        } catch {
            errorMessage = error.localizedDescription
        }
        isImporting = false
    }
}
