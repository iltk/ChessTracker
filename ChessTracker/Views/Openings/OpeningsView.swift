//
//  OpeningsView.swift
//  ChessTracker
//
//  Created by Illia on 2026-11-23.
//

import SwiftUI
import SwiftData

struct OpeningsView: View {
    @Query private var games: [Game]

    var body: some View {
        NavigationStack {
            List(OpeningStatsCalculator.openingStats(games: games)) { stats in
                OpeningRowView(stats: stats)
            }
            .navigationTitle("Openings")
        }
    }
}

#Preview {
    OpeningsView()
        .modelContainer(for: Game.self, inMemory: true)
}
