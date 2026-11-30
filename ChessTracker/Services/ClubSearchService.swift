//
//  ClubSearchService.swift
//  ChessTracker
//
//  Created by Illia on 2026-11-30.
//

import Foundation
import MapKit

struct ClubSearchService {

    /// Turns a location into a city name, e.g. "Oakville" 
    func cityName(for location: CLLocation) async throws -> String {
        guard let request = MKReverseGeocodingRequest(location: location) else {
            return "your area"
        }
        let items = try await request.mapItems
        return items.first?.addressRepresentations?.cityName ?? "your area"
    }
}
