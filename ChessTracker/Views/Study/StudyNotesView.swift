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
    @State private var showingAddNote = false
    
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
                    .swipeActions {
                        Button(role: .destructive) {
                            if let userID = authService.userID {
                                Task {
                                    await viewModel.deleteNote(note, userID: userID)
                                }
                            }
                        } label: {
                            Label("Delete", systemImage: "trash")
                        }
                    }
                }
                .overlay {
                    if viewModel.notes.isEmpty {
                        ContentUnavailableView("No study notes",systemImage: "book",
                                               description: Text("Notes about openings you want to improve appear here."))
                    }
                }
                .toolbar {
                    Button {
                        showingAddNote = true
                    } label: {
                        Label("Add note", systemImage: "plus")
                    }
                    .disabled(authService.userID == nil)
                }
                .sheet(isPresented: $showingAddNote) {
                    if let userID = authService.userID {
                        AddNoteView(viewModel: viewModel, userID: userID)
                    }
                }
                .task(id: authService.userID) {
                    if let userID = authService.userID {
                        viewModel.start(userID: userID)
                    }
                }
            }
        }
    }
}
