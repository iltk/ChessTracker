//
//  OnboardingView.swift
//  ChessTracker
//
//  Created by Illia on 2026-11-22.
//

import SwiftUI

/// home screen where the user links their chess.com account.
struct OnboardingView: View {
    @State private var viewModel = OnboardingViewModel()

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
            } else if let summary = viewModel.playerSummary {
                Label("Player found", systemImage: "checkmark.circle.fill")
                    .foregroundStyle(.green)
                Text(summary)
                    .foregroundStyle(.secondary)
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
}
