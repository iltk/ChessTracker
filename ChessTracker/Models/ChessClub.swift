//
//  ChessClub.swift
//  ChessTracker
//
//  Created by Illia on 2026-11-30.
//

import Foundation
import CoreLocation

struct ChessClub: Identifiable {
    let id = UUID()
    let name: String
    let address: String
    /// Distance from the user in kilometres.
    let distanceKm: Double
    /// Where the club is, for the map marker.
    let coordinate: CLLocationCoordinate2D
}
