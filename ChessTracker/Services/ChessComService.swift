//
//  ChessComService.swift
//  ChessTracker
//
//  Created by Illia on 2026-11-22.
//


import Foundation

/// dowloand data from the public chess.com API
struct ChessComService {
    let baseURL = "https://api.chess.com/pub/player/"
    
    /// chess.com  asks to add this so if smth they can contact the one who sends api 
    let userAgent = "ChessTracker/1.0 taracan096@gmail.com"

    /// Gets a player's profile from chess.com.
    func fetchProfile(username: String) async throws -> PlayerProfileDTO {
        let data = try await fetchData(from: baseURL + username.lowercased())
        return try makeDecoder().decode(PlayerProfileDTO.self, from: data)
    }

    /// Downloads data from a URL and checks that the request worked.
    private func fetchData(from urlString: String) async throws -> Data {
        guard let url = URL(string: urlString) else {
            throw URLError(.badURL)
        }

        var request = URLRequest(url: url)
        request.setValue(userAgent, forHTTPHeaderField: "User-Agent")

        let (data, response) = try await URLSession.shared.data(for: request)
        let status = (response as? HTTPURLResponse)?.statusCode ?? 0

        if status != 200 {
            throw URLError(.badServerResponse)
        }
        return data
    }

    /// A JSON decoder that turns names like "end_time" into "endTime".
    private func makeDecoder() -> JSONDecoder {
        let decoder = JSONDecoder()
        decoder.keyDecodingStrategy = .convertFromSnakeCase
        return decoder
    }
}
