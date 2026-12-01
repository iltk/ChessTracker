//
//  ClubsViewModel.swift
//  ChessTracker
//
//  Created by Illia on 2026-11-30.
//

import Foundation
import CoreLocation
import Observation

@Observable
final class ClubsViewModel {
    var city: String?
    var clubs: [ChessClub] = []
    var isLoading = false
    var errorMessage: String?

    private let clubSearchService = ClubSearchService()

    /// Looks up the city name and the chess clubs near this location.
    func load(near location: CLLocation) async {
        errorMessage = nil
        isLoading = true
        do {
            city = try await clubSearchService.cityName(for: location)
            clubs = try await clubSearchService.searchClubs(near: location)
        } catch {
            errorMessage = error.localizedDescription
        }
        isLoading = false
    }
}
