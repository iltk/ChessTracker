//
//  WDLBarView.swift
//  ChessTracker
//
//  Created by Illia on 2026-11-25.
//

import SwiftUI

/// bar split into wins (green), draws (grey) and losses (red)
struct WDLBarView: View {
    let wins: Int
    let draws: Int
    let losses: Int

    var body: some View {
        GeometryReader { geometry in
            let total = CGFloat(max(wins + draws + losses, 1))
            let width = geometry.size.width

            HStack(spacing: 0) {
                Rectangle()
                    .fill(.green)
                    .frame(width: width * CGFloat(wins) / total)
                Rectangle()
                    .fill(.gray)
                    .frame(width: width * CGFloat(draws) / total)
                Rectangle()
                    .fill(.red)
                    .frame(width: width * CGFloat(losses) / total)
            }
        }
        .frame(height: 6)
        .clipShape(Capsule())
    }
}

#Preview {
    WDLBarView(wins: 5, draws: 2, losses: 3)
        .padding()
}
