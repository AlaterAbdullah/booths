//
//  BoothService.swift
//  booths
//
//  Created by Abdullah Alater on 15/12/2026.
//

enum BoothService {
    static func fetchBooths(inCategory categoryID: Category.ID) async throws -> [Booth] {
        try await APIClient.local.get("categories/\(categoryID)/booths")
    }
}
