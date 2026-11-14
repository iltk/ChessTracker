//
//  ChessTrackerApp.swift
//  ChessTracker
//
//  Created by Illia on 2026-11-14.
//

import SwiftUI
import FirebaseCore

@main
struct ChessTrackerApp: App {
    @State private var authService = AuthService()
    
    init() {
        FirebaseApp.configure()
    }

    var body: some Scene {
        WindowGroup {
            RootTabView()
                .environment(authService)
                .task {
                    await authService.signInIfNeeded()
                }
            
        }
    }
}


