//
//  OpeningRowView.swift
//  ChessTracker
//
//  Created by Illia on 2026-11-25.
//

import SwiftUI

/// one row on the Openings tab with name, score, results and the win/draw/loss bar
struct OpeningRowView: View {
    let stats: OpeningStats

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            HStack {
                Text(stats.family)
                    .font(.headline)
                Spacer()
                Text("\(Int(stats.score.rounded()))%")
                    .font(.headline)
            }

            HStack {
                Text("\(stats.games) games · \(stats.wins)W \(stats.draws)D \(stats.losses)L")
                if stats.isLowSample {
                    Text("few games")
                        .padding(.horizontal, 6)
                        .background(.gray.opacity(0.2), in: Capsule())
                }
            }
            .font(.caption)
            .foregroundStyle(.secondary)

            WDLBarView(wins: stats.wins, draws: stats.draws, losses: stats.losses)
        }
        .padding(.vertical, 4)
        .opacity(stats.isLowSample ? 0.5 : 1)
    }
}

#Preview {
    VStack {
        OpeningRowView(stats: OpeningStats(family: "Italian Game", games: 10, wins: 5, draws: 2, losses: 3))
        OpeningRowView(stats: OpeningStats(family: "Bird Opening", games: 2, wins: 1, draws: 0, losses: 1))
    }
    .padding()
}
