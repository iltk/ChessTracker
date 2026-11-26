//
//  SummaryCardsView.swift
//  ChessTracker
//
//  Created by Illia on 2026-11-26.
//



import SwiftUI

/// Four cards with the overall numbers, rating, score, score as White and as Black.
struct SummaryCardsView: View {
    let summary: SummaryStats

    var body: some View {
        VStack(spacing: 10) {
            HStack(spacing: 10) {
                card(title: "Rating", value: "\(summary.rating)")
                card(title: "Score", value: "\(Int(summary.overallScore.rounded()))%")
            }
            HStack(spacing: 10) {
                card(title: "As White", value: "\(Int(summary.whiteScore.rounded()))%")
                card(title: "As Black", value: "\(Int(summary.blackScore.rounded()))%")
            }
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
    SummaryCardsView(summary: SummaryStats(rating: 1120, overallScore: 54, whiteScore: 58, blackScore: 49))
        .padding()
}
