//
//  GameFilter.swift
//  ChessTracker
//
//  Created by Illia on 2026-11-25.
//

import Foundation


/// time control options for the filter
enum TimeControlFilter: String, CaseIterable, Identifiable {
    case all
    case bullet
    case blitz
    case rapid

    var id: String { rawValue }
}

/// Colour options for the filter
enum ColorFilter: String, CaseIterable, Identifiable {
    case both
    case white
    case black

    var id: String { rawValue }
}

/// The filter choices on the Openings tab
struct GameFilter {
    var timeControl = TimeControlFilter.all
    var color = ColorFilter.both
    var ratedOnly = false
    var searchText = ""
}


/// How the opening list is sorted
enum SortOption: String, CaseIterable, Identifiable {
    case mostGames = "Most games"
    case lowestScore = "Lowest score"

    var id: String { rawValue }
}
