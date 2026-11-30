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
    var isLoading = false
    var errorMessage: String?

    private let clubSearchService = ClubSearchService()

    func load(near location: CLLocation) async {
        errorMessage = nil
        isLoading = true
        do {
            city = try await clubSearchService.cityName(for: location)
        } catch {
            errorMessage = error.localizedDescription
        }
        isLoading = false
    }
}
