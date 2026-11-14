//
//  AuthService.swift
//  ChessTracker
//
//  Created by Illia on 2026-11-14.
//

import Foundation
import Observation
@preconcurrency import FirebaseAuth


@Observable
final class AuthService {
    ///  signed-in user's Firebase ID
    private(set) var userID: String?

    private(set) var errorMessage: String?

    
    func signInIfNeeded() async {
        if let user = Auth.auth().currentUser {
            userID = user.uid
            return
        }
        do {
            let result = try await Auth.auth().signInAnonymously()
            userID = result.user.uid
        } catch {
            errorMessage = error.localizedDescription
        }
    }
}
