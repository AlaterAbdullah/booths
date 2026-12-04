//
//  CategoryService.swift
//  booths
//
//  Created by Abdullah Alater on 28/11/2026.
//

/// Loads the compass categories from the backend.
/// Call it from anywhere: `try await CategoryService.fetchCategories()`.
enum CategoryService {
    static func fetchCategories() async throws -> [ShopCategory] {
        let responses: [CategoryResponse] = try await APIClient.local.get("categories")
        return responses.map { ShopCategory(id: $0.slug, title: $0.name, symbolName: $0.icon) }
    }
}

/// One category exactly as the backend sends it in JSON.
private struct CategoryResponse: Decodable {
    let slug: String
    let name: String
    let icon: String
}
