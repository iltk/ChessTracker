//
//  OpeningDetailView.swift
//  ChessTracker
//
//  Created by Illia on 2026-11-26.
//

import SwiftUI
import SwiftData

/// Shows one opening, its score, number of games and the list of games
struct OpeningDetailView: View {
    let family: String
    @Query(sort: \Game.endDate, order: .reverse) private var allGames: [Game]
    @State private var viewModel = OpeningDetailViewModel()

    var body: some View {
        let games = viewModel.games(for: family, from: allGames)

        List {
            Section {
                HStack {
                    Text("Score")
                    Spacer()
                    Text("\(Int(viewModel.score(of: games).rounded()))%")
                        .bold()
                }
                HStack {
                    Text("Games")
                    Spacer()
                    Text("\(games.count)")
                        .bold()
                }
            }

            Section("Games") {
                ForEach(games) { game in
                    GameRowView(game: game)
                }
            }
        }
        .navigationTitle(family)
    }
}

#Preview {
    NavigationStack {
        OpeningDetailView(family: "Italian Game")
    }
    .modelContainer(for: Game.self, inMemory: true)
}
