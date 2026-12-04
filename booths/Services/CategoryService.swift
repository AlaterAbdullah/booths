//
//  CategoryService.swift
//  booths
//
//  Created by Abdullah Alater on 28/11/2026.
//


enum CategoryService {
    static func fetchCategories() async throws -> [Category] {
        try await APIClient.local.get("categories")
    }
}
