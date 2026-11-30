//
//  StudyNoteRepository.swift
//  ChessTracker
//
//  Created by Illia on 2026-11-30.
//

import Foundation
import Observation
@preconcurrency import FirebaseFirestore

/// Reads and writes the user's study notes in Firestore under users/{userID}/studyNotes
@Observable
final class StudyNoteRepository {

    var notes: [StudyNote] = []

    private let db = Firestore.firestore()
    private var listener: ListenerRegistration?

    /// The Firestore folder that holds one user's notes.
    private func collection(for userID: String) -> CollectionReference {
        db.collection("users").document(userID).collection("studyNotes")
    }

    /// Starts listening for changes and notes updates every time a note is added or deleted.
    func startListening(userID: String) {
        listener?.remove()
        listener = collection(for: userID)
            .order(by: "createdAt", descending: true)
            .addSnapshotListener { [weak self] snapshot, error in
                guard let documents = snapshot?.documents else {
                    return
                }
                var result: [StudyNote] = []
                for document in documents {
                    if let note = try? document.data(as: StudyNote.self) {
                        result.append(note)
                    }
                }
                self?.notes = result
            }
    }
    
    /// Saves a new note in Firestore. 
    func add(_ note: StudyNote, userID: String) throws {
        _ = try collection(for: userID).addDocument(from: note)
    }
    
    /// Deletes a note from Firestore..
    func delete(_ note: StudyNote, userID: String) async throws {
        guard let id = note.id else {
            return
        }
        try await collection(for: userID).document(id).delete()
    }
}
