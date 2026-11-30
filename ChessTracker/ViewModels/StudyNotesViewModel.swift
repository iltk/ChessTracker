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
}
