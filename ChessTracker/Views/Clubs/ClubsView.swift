//
//  ClubsView.swift
//  ChessTracker
//
//  Created by Illia on 2026-11-30.
//

import SwiftUI
import MapKit

struct ClubsView: View {
    @State private var locationManager = LocationManager()
    @State private var viewModel = ClubsViewModel()

    var body: some View {
        NavigationStack {
            List {
                if locationManager.isDenied {
                    Text("Location access is off. Turn it on in Settings to find clubs near you.")
                        .foregroundStyle(.secondary)
                } else if locationManager.location == nil || viewModel.isLoading {
                    ProgressView("Finding clubs near you…")
                } else if let city = viewModel.city {
                    Text("Clubs near \(city)")
                        .font(.headline)

                    if viewModel.clubs.isEmpty {
                        Text("No chess clubs found within 10 km.")
                            .foregroundStyle(.secondary)
                    } else {
                        
                        Map {
                            ForEach(viewModel.clubs) { club in
                                Marker(club.name, coordinate: club.coordinate)
                            }
                        }
                        .frame(height: 250)
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                    }

                    ForEach(viewModel.clubs) { club in
                        HStack {
                            VStack(alignment: .leading) {
                                Text(club.name)
                                Text(club.address)
                                    .font(.caption)
                                    .foregroundStyle(.secondary)
                            }
                            Spacer()
                            Text(String(format: "%.1f km", club.distanceKm))
                                .foregroundStyle(.secondary)
                        }
                    }
                }

                if let error = locationManager.errorMessage ?? viewModel.errorMessage {
                    Text(error)
                        .foregroundStyle(.red)
                }
            }
            .navigationTitle("Clubs")
            .toolbar {
                Button {
                    locationManager.getLocation()
                } label: {
                    Label("Refresh", systemImage: "arrow.clockwise")
                }
            }
            .onAppear {
                locationManager.getLocation()
            }
            .task(id: locationManager.location) {
                if let location = locationManager.location {
                    await viewModel.load(near: location)
                }
            }
        }
    }
}

#Preview {
    ClubsView()
}
