//
//  OnboardingView.swift
//  ChessTracker
//
//  Created by Illia on 2026-11-22.
//

import SwiftUI
import SwiftData

/// home screen where the user links their chess.com account.
struct OnboardingView: View {
    @State private var viewModel = OnboardingViewModel()
    @Environment(GameSyncService.self) private var syncService
    @Environment(\.modelContext) private var context
    @AppStorage(StorageKeys.username) private var storedUsername = ""

    var body: some View {
        VStack(spacing: 20) {
            Spacer()

            Image(systemName: "checkerboard.rectangle")
                .font(.system(size: 56))
                .foregroundStyle(.tint)

            Text("Chess Tracker")
                .font(.largeTitle.bold())

            Text("Link your chess.com account to see how you score with every opening.")
                .multilineTextAlignment(.center)
                .foregroundStyle(.secondary)

            TextField("chess.com username", text: $viewModel.username)
                .textInputAutocapitalization(.never)
                .autocorrectionDisabled()
                .textFieldStyle(.roundedBorder)
                .onChange(of: viewModel.username) {
                    viewModel.playerSummary = nil
                    viewModel.errorMessage = nil
                }

            if viewModel.isLoading {
                ProgressView("Looking up player…")
            } else if viewModel.isImporting {
                ProgressView(value: Double(syncService.monthsDone),
                             total:Double(max(syncService.monthsTotal, 1)))
                Text("\(syncService.monthsDone) of \(syncService.monthsTotal) months · \(syncService.gamesSaved) games")
                    .font(.footnote)
                    .foregroundStyle(.secondary)
            } else if let count = viewModel.importedCount {
                Label("Saved \(count) games", systemImage: "tray.and.arrow.down.fill")
                    .foregroundStyle(.green)
            } else if let summary = viewModel.playerSummary {
                Label("Player found", systemImage: "checkmark.circle.fill")
                    .foregroundStyle(.green)
                Text(summary)
                    .foregroundStyle(.secondary)
                Button("Import games") {
                    Task {
                        await viewModel.importGames(syncService: syncService, context: context)
                        if viewModel.importedCount != nil {
                            storedUsername = viewModel.cleanUsername
                        }
                    }
                }
                .buttonStyle(.borderedProminent)
            } else {
                Button("Find player") {
                    Task {
                        await viewModel.findPlayer()
                    }
                }
                .buttonStyle(.borderedProminent)
                .disabled(viewModel.cleanUsername.isEmpty)
            }

            if let error = viewModel.errorMessage {
                Text(error)
                    .foregroundStyle(.red)
                    .multilineTextAlignment(.center)
            }

            Spacer()
        }
        .padding()
    }
}

#Preview {
    OnboardingView()
        .environment(GameSyncService())
        .modelContainer(for: Game.self, inMemory: true)
}
