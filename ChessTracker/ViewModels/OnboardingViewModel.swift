//
//  OnboardingViewModel.swift
//  ChessTracker
//
//  Created by Illia on 2026-11-22.
//

import Foundation
import Observation

/// Logic for the onboarding screen
@Observable
final class OnboardingViewModel {
    var username = ""
    /// Text shown when the player is found.
    var playerSummary: String?
    var isLoading = false

    let api = ChessComService()

    /// The username without spaces, in lowercase.
    var cleanUsername: String {
        username.trimmingCharacters(in: .whitespaces).lowercased()
    }

    /// Looks up the player on chess.com.
    func findPlayer() async {
        playerSummary = nil
        isLoading = true
        do {
            let profile = try await api.fetchProfile(username: cleanUsername)
            playerSummary = profile.username
        } catch {
            print("Find player failed: \(error)")
        }
        isLoading = false
    }
}
