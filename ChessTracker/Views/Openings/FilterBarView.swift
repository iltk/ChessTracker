//
//  FilterBarView.swift
//  ChessTracker
//
//  Created by Illia on 2026-11-25.
//

import SwiftUI

/// The filter controls  ttime control, colour and rated only
struct FilterBarView: View {
    
    @Binding var filter: GameFilter

    var body: some View {
        VStack(spacing: 10) {
            Picker("Time control", selection: $filter.timeControl) {
                ForEach(TimeControlFilter.allCases) { option in
                    Text(option.rawValue.capitalized).tag(option)
                }
            }
            .pickerStyle(.segmented)

            Picker("Colour", selection: $filter.color) {
                ForEach(ColorFilter.allCases) { option in
                    Text(option.rawValue.capitalized).tag(option)
                }
            }
            .pickerStyle(.segmented)

            Toggle("Rated games only", isOn: $filter.ratedOnly)
        }
    }
}

#Preview {
    FilterBarView(filter: .constant(GameFilter()))
        .padding()
}
