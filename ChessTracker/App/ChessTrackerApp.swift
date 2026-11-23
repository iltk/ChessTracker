//
//  ChessTrackerApp.swift
//  ChessTracker
//
//  Created by Illia on 2026-11-14.
//

import SwiftUI
import SwiftData
import FirebaseCore

@main
struct ChessTrackerApp: App {
    @AppStorage(StorageKeys.username) private var username = ""
    @State private var authService = AuthService()
    @State private var syncService = GameSyncService()

    init() {
        FirebaseApp.configure()
    }

    var body: some Scene {
        WindowGroup {
            Group {
                if username.isEmpty {
                    OnboardingView()
                } else {
                    RootTabView()
                }
            }
            .environment(authService)
            .environment(syncService)
            .task {
                await authService.signInIfNeeded()
            }
        }
        .modelContainer(for: Game.self)
    }
}
