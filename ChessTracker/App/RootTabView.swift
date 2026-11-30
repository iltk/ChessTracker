//
//  RootTabView.swift
//  ChessTracker
//
//  Created by Illia on 2026-11-14.
//

import SwiftUI
import SwiftData

/// apps main screen
struct RootTabView: View {
    var body: some View {
        TabView {
            OpeningsView()
                .tabItem { Label("Openings", systemImage: "chart.bar") }

            StudyNotesView()
                .tabItem { Label("Study", systemImage: "book") }

            Text("Clubs")
                .tabItem { Label("Clubs", systemImage: "mappin.and.ellipse") }
        }
    }
}

#Preview {
    RootTabView()
        .modelContainer(for: Game.self, inMemory: true)
}
