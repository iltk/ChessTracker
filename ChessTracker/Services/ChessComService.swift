//
//  ChessComService.swift
//  ChessTracker
//
//  Created by Illia on 2026-11-22.
//


import Foundation

/// error  shown to the user when chess.com can't reched
enum ChessComError: LocalizedError {
    case userNotFound
    case badResponse

    var errorDescription: String? {
        switch self {
        case .userNotFound:
            return "No chess.com player with that username."
        case .badResponse:
            return "chess.com didn't respond correctly. Try again later."
        }
    }
}

/// downloads data from the public chess.com API.
struct ChessComService {
    let baseURL = "https://api.chess.com/pub/player/"
    
    /// chess.com  asks to add this so if smth they can contact the one who sends api
    let userAgent = "ChessTracker/1.0 taracan096@gmail.com"

    /// Gets a player's current ratings.
    func fetchStats(username: String) async throws -> PlayerStatsDTO {
        let data = try await fetchData(from: baseURL + username.lowercased() + "/stats")
        return try makeDecoder().decode(PlayerStatsDTO.self, from: data)
    }
    
    /// Gets the URLs of all monthly game archives
    func fetchArchives(username: String) async throws -> [URL] {
        let data = try await fetchData(from: baseURL + username.lowercased() + "/games/archives")
        return try makeDecoder().decode(ArchivesDTO.self, from: data).archives
    }

    /// Gets every game from one monthly archive
    func fetchMonth(_ url: URL) async throws -> [GameDTO] {
        let data = try await fetchData(from: url.absoluteString)
        return try makeDecoder().decode(MonthlyGamesDTO.self, from: data).games
    }

    /// Downloads data from a URL and checks that the request worked.
    private func fetchData(from urlString: String) async throws -> Data {
        guard let url = URL(string: urlString) else {
            throw ChessComError.badResponse
        }

        var request = URLRequest(url: url)
        request.setValue(userAgent, forHTTPHeaderField: "User-Agent")

        let (data, response) = try await URLSession.shared.data(for: request)
        let status = (response as? HTTPURLResponse)?.statusCode ?? 0

        if status == 404 {
            throw ChessComError.userNotFound
        }
        if status != 200 {
            throw ChessComError.badResponse                            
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



