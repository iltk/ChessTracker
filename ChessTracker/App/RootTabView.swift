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
    @Query private var games: [Game]   ///TODO: temp for testing

    var body: some View {
        TabView {
            Text("\(games.count) games saved")
                .tabItem { Label("Openings", systemImage: "chart.bar") }

            Text("Study")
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
