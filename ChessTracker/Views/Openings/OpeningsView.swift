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
                HStack {
                    Text(stats.family)
                    Spacer()
                    Text("\(stats.games) games \(Int(stats.score.rounded()))%")
                        .foregroundStyle(.secondary)
                }
            }
            .navigationTitle("Openings")
        }
    }
}

#Preview {
    OpeningsView()
        .modelContainer(for: Game.self, inMemory: true)
}
