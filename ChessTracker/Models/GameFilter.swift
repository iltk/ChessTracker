//
//  GameFilter.swift
//  ChessTracker
//
//  Created by Illia on 2026-11-25.
//

import Foundation


/// Colour options for the filter
enum ColorFilter: String, CaseIterable, Identifiable {
    case both
    case white
    case black

    var id: String { rawValue }
}

/// The filter choices on the Openings tab
struct GameFilter {
    var color = ColorFilter.both
    var searchText = ""
}
