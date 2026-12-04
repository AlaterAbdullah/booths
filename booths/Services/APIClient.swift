//
//  APIClient.swift
//  booths
//
//  Created by Abdullah Alater on 28/11/2026.
//

import Foundation
struct APIClient {
    let baseURL: URL


    func get<Response: Decodable>(_ path: String) async throws -> Response {
        let request = URLRequest(url: baseURL.appending(path: path))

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
