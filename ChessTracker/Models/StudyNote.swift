//
//  StudyNote.swift
//  ChessTracker
//
//  Created by Illia on 2026-11-30.
//

import Foundation
@preconcurrency import FirebaseFirestore

/// A study note the user keeps about an opening, stored in Firestore
struct StudyNote: Codable, Identifiable {
    /// The Firestore document ID
    @DocumentID var id: String?
    var title: String
    var opening: String
    var notes: String
    var createdAt: Date
}
