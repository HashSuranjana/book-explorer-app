//
//  BookService.swift
//  BookExplorer
//
//  Created by HashX on 2026-07-02.
//

import Foundation

enum NetworkError: Error {
    case invalidURL
    case invalidResponse
    case decodingFailed
}

struct BookService {
    static func fetchBooks(searchTerm: String? = nil) async throws -> [Book] {
        var urlString = "https://gutendex.com/books/"
        if let term = searchTerm, !term.isEmpty {
            // percent-encode the user's search text
            let encoded = term.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? term
            urlString += "?search=\(encoded)"
        }

        guard let url = URL(string: urlString) else {
            throw NetworkError.invalidURL
        }

        let (data, response) = try await URLSession.shared.data(from: url)

        guard let httpResponse = response as? HTTPURLResponse,
              httpResponse.statusCode == 200 else {
            throw NetworkError.invalidResponse
        }

        do {
            let decoded = try JSONDecoder().decode(BookResponse.self, from: data)
            return decoded.results
        } catch {
            throw NetworkError.decodingFailed
        }
    }
}
