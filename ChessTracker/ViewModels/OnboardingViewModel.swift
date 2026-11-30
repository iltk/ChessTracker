//
//  OnboardingViewModel.swift
//  ChessTracker
//
//  Created by Illia on 2026-11-22.
//

import Foundation
import SwiftData
import Observation

/// Logic for the onboarding screen: finds the player and runs the first import.
@Observable
final class OnboardingViewModel {
    var username = ""
    /// Text shown when the player is found.
    var playerSummary: String?
    /// Error text shown in red, or nil when there's no error.
    var errorMessage: String?
    var isLoading = false
    var isImporting = false
    /// How many games the import saved, or nil before importing.
    var importedCount: Int?

    let api = ChessComService()

    /// The username without spaces, in lowercase.
    var cleanUsername: String {
        username.trimmingCharacters(in: .whitespaces).lowercased()
    }

    /// Checks that the player exists by loading their list of monthly archives.
    func findPlayer() async {
        playerSummary = nil
        errorMessage = nil
        isLoading = true
        do {
            let archives = try await api.fetchArchives(username: cleanUsername)
            playerSummary = "\(cleanUsername) · \(archives.count) months of games"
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
