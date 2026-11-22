//
//  ChessComDTOs.swift
//  ChessTracker
//
//  Created by Illia on 2026-11-22.
//

import Foundation

/// A player's ratings for each time class, from the stats endpoint.
/// A time class is nil if the player has never played it.
struct PlayerStatsDTO: Decodable {
    let chessBullet: ModeStatsDTO?
    let chessBlitz: ModeStatsDTO?
    let chessRapid: ModeStatsDTO?

    /// showing the actual rating for the each subtype
    var ratingSummary: String {
        var parts: [String] = []
        if let bullet = chessBullet {
            parts.append("Bullet \(bullet.last.rating)")
        }
        if let blitz = chessBlitz {
            parts.append("Blitz \(blitz.last.rating)")
        }
        if let rapid = chessRapid {
            parts.append("Rapid \(rapid.last.rating)")
        }
        if parts.isEmpty {
            return "No rated games yet"
        }
        return parts.joined(separator: " · ")
    }
}

///  Only the latest rating is used
struct ModeStatsDTO: Decodable {
    let last: RatingDTO
}

/// single rating value
struct RatingDTO: Decodable {
    let rating: Int
}
