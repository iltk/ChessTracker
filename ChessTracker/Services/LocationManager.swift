//
//  LocationManager.swift
//  ChessTracker
//
//  Created by Illia on 2026-11-30.
//

import Foundation
import CoreLocation
import Observation

@Observable
final class LocationManager: NSObject, CLLocationManagerDelegate {
    var location: CLLocation?
    var isDenied = false
    var errorMessage: String?

    @ObservationIgnored
    private let manager = CLLocationManager()

    override init() {
        super.init()
        manager.delegate = self
        manager.desiredAccuracy = kCLLocationAccuracyHundredMeters
    }

    func getLocation() {
        switch manager.authorizationStatus {
        case .notDetermined:
            manager.requestWhenInUseAuthorization()
        case .authorizedWhenInUse, .authorizedAlways:
            isDenied = false
            manager.requestLocation()
        case .denied, .restricted:
            isDenied = true
        @unknown default:
            break
        }
    }

    /// Called when the user answers the permission prompt.
    func locationManagerDidChangeAuthorization(_ manager: CLLocationManager) {
        getLocation()
    }

    /// Called when a new location arrives.
    func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
        guard let latest = locations.last else {
            return
        }
        location = latest
    }

    /// Called when the location can't be found.
    func locationManager(_ manager: CLLocationManager, didFailWithError error: Error) {
        errorMessage = error.localizedDescription
    }
}
