//
//  OnboardingViewModel.swift
//  ChessTracker
//
//  Created by Illia on 2026-11-22.
//

import Foundation
import Observation

/// Logic for the onboarding screen.
@Observable
final class OnboardingViewModel {
    var username = ""
    
    /// Text shown when the player is found
    var playerSummary: String?
    /// Error text shown in red, or nil when there's no error.
    var errorMessage: String?
    var isLoading = false

    let api = ChessComService()

    ///  username without spaces, in lowercase.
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
}
