//
//  OpeningStats.swift
//  ChessTracker
//
//  Created by Illia on 2026-11-23.
//

import Foundation

/// Stats for one opening family
struct OpeningStats: Identifiable {
    let family: String
    var games: Int

    /// Each family appears once
    var id: String { family }
}
