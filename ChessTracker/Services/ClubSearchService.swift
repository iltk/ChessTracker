//
//  ClubSearchService.swift
//  ChessTracker
//
//  Created by Illia on 2026-11-30.
//

import Foundation
import MapKit

/// Uses MapKit to find the user's city and chess clubs near them.
struct ClubSearchService {
    /// How far to search, in metres.
    let radius = 10_000.0

    /// Turns a location into a city name, e.g. "Oakville"
    func cityName(for location: CLLocation) async throws -> String {
        guard let request = MKReverseGeocodingRequest(location: location) else {
            return "your area"
        }
        let items = try await request.mapItems
        return items.first?.addressRepresentations?.cityName ?? "your area"
    }

    /// Searches for "chess club" within 10 km and returns the clubs closest first.
    func searchClubs(near location: CLLocation) async throws -> [ChessClub] {
        let request = MKLocalSearch.Request()
        request.naturalLanguageQuery = "chess club"
        request.region = MKCoordinateRegion(center: location.coordinate,
                                            latitudinalMeters: radius * 2,
                                            longitudinalMeters: radius * 2)

        let search = MKLocalSearch(request: request)
        let response = try await search.start()

        var clubs: [ChessClub] = []
        for item in response.mapItems {
            let distance = item.location.distance(from: location)   // in metres
            if distance > radius {
                continue                                           // outside 10 km
            }
            clubs.append(ChessClub(name: item.name ?? "Chess club",
                                   address: item.address?.shortAddress ?? "",
                                   distanceKm: distance / 1000,
                                   coordinate: item.location.coordinate))
        }

        // Closest first.
        clubs.sort(by: { a, b in a.distanceKm < b.distanceKm })
        return clubs
    }
}
