//
//  OpeningsView.swift
//  ChessTracker
//
//  Created by Illia on 2026-11-23.
//


import SwiftUI
import SwiftData

/// every opening played, with its score and results
struct OpeningsView: View {
    @Query private var games: [Game]
    @State private var viewModel = OpeningsViewModel()

    var body: some View {
        NavigationStack {
            List {
                Picker("Time control", selection: $viewModel.filter.timeControl) {
                    ForEach(TimeControlFilter.allCases) { option in
                        Text(option.rawValue.capitalized).tag(option)
                    }
                }
                .pickerStyle(.segmented)

                ForEach(viewModel.rows(from: games)) { stats in
                    OpeningRowView(stats: stats)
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
