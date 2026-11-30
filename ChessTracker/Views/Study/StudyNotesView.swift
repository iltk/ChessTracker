//
//  StudyNotesView.swift
//  ChessTracker
//
//  Created by Illia on 2026-11-30.
//

import SwiftUI

struct StudyNotesView: View {
    @Environment(AuthService.self) private var authService
    @State private var viewModel = StudyNotesViewModel()

    var body: some View {
        NavigationStack {
            List {
                if let error = viewModel.errorMessage {
                    Text(error)
                        .foregroundStyle(.red)
                }

                ForEach(viewModel.notes) { note in
                    VStack(alignment: .leading, spacing: 4) {
                        Text(note.title)
                            .font(.headline)
                        Text(note.opening)
                            .font(.caption)
                            .foregroundStyle(.secondary)
                        if !note.notes.isEmpty {
                            Text(note.notes)
                                .font(.subheadline)
                        }
                    }
                }
            }
            .overlay {
                if viewModel.notes.isEmpty {
                    ContentUnavailableView("No study notes",
                                           systemImage: "book",
                                           description: Text("Notes about openings you want to improve appear here."))
                }
            }
            .navigationTitle("Study")
            .task(id: authService.userID) {
                if let userID = authService.userID {
                    viewModel.start(userID: userID)
                }
            }
        }
    }
}
