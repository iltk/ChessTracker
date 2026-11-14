//
//  RootTabView.swift
//  ChessTracker
//
//  Created by Illia on 2026-11-14.
//


import SwiftUI

struct RootTabView: View {
    var body: some View {
        TabView {
            Text("Openings")
                .tabItem { Label("Openings", systemImage: "chart.bar") }

            Text("Study")
                .tabItem { Label("Study", systemImage: "book") }

            Text("Clubs")
                .tabItem { Label("Clubs", systemImage: "mappin.and.ellipse") }
        }
    }
}

#Preview {
    RootTabView()
}
