//
//  AddNoteView.swift
//  ChessTracker
//
//  Created by Illia on 2026-11-30.
//

import SwiftUI

struct AddNoteView: View {
    let viewModel: StudyNotesViewModel
    let userID: String

    @Environment(\.dismiss) private var dismiss
    @State private var title = ""
    @State private var opening = ""
    @State private var notes = ""

    var body: some View {
        NavigationStack {
            Form {
                TextField("Title", text: $title)
                TextField("Opening, e.g. Sicilian Defense", text: $opening)
                TextField("Notes", text: $notes, axis: .vertical)
                    .lineLimit(3...8)
            }
            .navigationTitle("New note")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        if viewModel.addNote(title: title, opening: opening, notes: notes, userID: userID) {
                            dismiss()
                        }
                    }
                    .disabled(title.trimmingCharacters(in: .whitespaces).isEmpty)
                }
            }
        }
    }
}
