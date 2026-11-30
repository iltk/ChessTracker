//
//  SummaryCardsView.swift
//  ChessTracker
//
//  Created by Illia on 2026-11-26.
//



import SwiftUI

/// Two cards with the overall numbers: current rapid rating and overall score.
struct SummaryCardsView: View {
    let summary: SummaryStats

    var body: some View {
        HStack(spacing: 10) {
            card(title: "Rapid rating", value: "\(summary.rating)")
            card(title: "Score", value: "\(Int(summary.overallScore.rounded()))%")
        }
    }

    /// One card: a big number with a small label underneath.
    private func card(title: String, value: String) -> some View {
        VStack(spacing: 4) {
            Text(value)
                .font(.title2.bold())
            Text(title)
                .font(.caption)
                .foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 12)
        .background(.gray.opacity(0.15), in: RoundedRectangle(cornerRadius: 12))
    }
}

#Preview {
    SummaryCardsView(summary: SummaryStats(rating: 1120, overallScore: 54))
        .padding()
}
