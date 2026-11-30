//
//  OpeningsView.swift
//  ChessTracker
//
//  Created by Illia on 2026-11-23.
//


import SwiftUI
import SwiftData

/// every opening played, with its score and results.
struct OpeningsView: View {
    @Query(sort: \Game.endDate, order: .reverse) private var games: [Game]
    @Environment(GameSyncService.self) private var syncService
    @Environment(\.modelContext) private var context
    @AppStorage(StorageKeys.username) private var username = ""
    @State private var viewModel = OpeningsViewModel()

    var body: some View {
        NavigationStack {
            List {
                if let error = viewModel.errorMessage {
                    Text(error)
                        .foregroundStyle(.red)
                }

                SummaryCardsView(summary: viewModel.summary(from: games))

                // Only rapid games are imported, so say so.
                Label("Rapid games only", systemImage: "timer")
                    .font(.caption)
                    .foregroundStyle(.secondary)

                // Filters
                VStack(spacing: 10) {
                    Picker("Colour", selection: $viewModel.filter.color) {
                        ForEach(ColorFilter.allCases) { option in
                            Text(option.rawValue.capitalized).tag(option)
                        }
                    }
                    .pickerStyle(.segmented)
                }

                // One row per opening; tap to open its detail screen.
                ForEach(viewModel.rows(from: games)) { stats in
                    NavigationLink(value: stats.family) {
                        OpeningRowView(stats: stats)
                    }
                }
            }
            .navigationDestination(for: String.self) { family in
                OpeningDetailView(family: family)
            }
            .navigationTitle("Openings")
            .searchable(text: $viewModel.filter.searchText, prompt: "Search openings")
            .refreshable {
                await viewModel.refresh(username: username, syncService: syncService, context: context)
            }
            .toolbar {
                Menu {
                    Button(role: .destructive) {
                        if viewModel.switchUser(syncService: syncService, context: context) {
                            username = ""          // empty username → the app shows onboarding
                        }
                    } label: {
                        Label("Switch user", systemImage: "person.crop.circle.badge.xmark")
                    }
                } label: {
                    Label("More", systemImage: "ellipsis.circle")
                }
            }
        }
    }
}

#Preview {
    OpeningsView()
        .environment(GameSyncService())
        .modelContainer(for: Game.self, inMemory: true)
}
