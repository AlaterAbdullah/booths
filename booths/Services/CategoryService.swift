//
//  CategoryService.swift
//  booths
//
//  Created by Abdullah Alater on 28/11/2026.
//


enum CategoryService {
    static func fetchCategories() async throws -> [ShopCategory] {
        let categories: [Category] = try await APIClient.local.get("categories")
        return categories.map { ShopCategory(id: $0.slug, title: $0.name, symbolName: $0.icon) }
    }
}
