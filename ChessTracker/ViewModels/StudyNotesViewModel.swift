//
//  StudyNotesViewModel.swift
//  ChessTracker
//
//  Created by Illia on 2026-11-30.
//

import Foundation
import Observation

@Observable
final class StudyNotesViewModel {
    let repository = StudyNoteRepository()
    /// Error text shown at the top of the list, or nil.
    var errorMessage: String?

    /// The notes to show, newest first.
    var notes: [StudyNote] {
        repository.notes
    }

    /// Starts loading the signed-in user's notes.
    func start(userID: String) {
        repository.startListening(userID: userID)
    }
        func addNote(title: String, opening: String, notes: String, userID: String) -> Bool {
        errorMessage = nil
        let note = StudyNote(title: title, opening: opening, notes: notes, createdAt: Date())
        do {
            try repository.add(note, userID: userID)
            return true
        } catch {
            errorMessage = error.localizedDescription
            return false
        }
    }
    
    
    func deleteNote(_ note: StudyNote, userID: String) async {
        errorMessage = nil
        do {
            try await repository.delete(note, userID: userID)
        } catch {
            errorMessage = error.localizedDescription
        }
    }
}
