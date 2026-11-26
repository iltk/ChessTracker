//
//  GameRowView.swift
//  ChessTracker
//
//  Created by Illia on 2026-11-26.
//

import SwiftUI

/// one game in a list, result, opponent, date and the colour played.
struct GameRowView: View {
    let game: Game

    var body: some View {
        HStack {
            Text(resultLetter)
                .font(.headline)
                .foregroundStyle(resultColor)
                .frame(width: 24)

            VStack(alignment: .leading) {
                Text("vs \(game.opponentName) (\(game.opponentRating))")
                Text(game.endDate, style: .date)
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }

            Spacer()

            Text(game.color == .white ? "White" : "Black")
                .font(.caption)
                .foregroundStyle(.secondary)
        }
    }

   
    private var resultLetter: String {
        switch game.result {
        case .win:
            return "W"
        case .draw:
            return "D"
        case .loss:
            return "L"
        }
    }

    private var resultColor: Color {
        switch game.result {
        case .win:
            return .green
        case .draw:
            return .gray
        case .loss:
            return .red
        }
    }
}
