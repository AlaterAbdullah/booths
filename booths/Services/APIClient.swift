//
//  APIClient.swift
//  booths
//
//  Created by Abdullah Alater on 28/11/2026.
//

import Foundation
struct APIClient {
    let baseURL: URL

    /// Loads `path` (e.g. "categories") and decodes the JSON reply into `Response`.
    func get<Response: Decodable>(_ path: String) async throws -> Response {
        var request = URLRequest(url: baseURL.appending(path: path))
        // Tells the backend which language to answer in ("ar" or "en").
        request.setValue(Bundle.main.preferredLocalizations.first ?? "en", forHTTPHeaderField: "Accept-Language")

        let (data, response) = try await URLSession.shared.data(for: request)
        guard let httpResponse = response as? HTTPURLResponse, (200..<300).contains(httpResponse.statusCode) else {
            throw URLError(.badServerResponse)
        }
        return try JSONDecoder().decode(Response.self, from: data)
    }
}

extension APIClient {
    static let local = APIClient(baseURL: URL(string: "http://localhost:8080/api/v1")!)
}
