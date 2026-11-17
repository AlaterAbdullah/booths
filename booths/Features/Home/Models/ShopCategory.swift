//
//  ShopCategory.swift
//  booths
//
//  Created by Abdullah Alater on 14/11/2026.
//

import Foundation

struct ShopCategory: Identifiable {
    let id: String
    let title: LocalizedStringResource
    let symbolName: String
}

extension ShopCategory {
    /// Placeholder categories until they are loaded from the backend.
    static let defaultCategories: [ShopCategory] = [
        ShopCategory(id: "clothes", title: "category_clothes", symbolName: "tshirt"),
        ShopCategory(id: "shoes", title: "category_shoes", symbolName: "shoe"),
        ShopCategory(id: "accessories", title: "category_accessories", symbolName: "eyeglasses"),
        ShopCategory(id: "beauty", title: "category_beauty", symbolName: "sparkles"),
        ShopCategory(id: "home", title: "category_home", symbolName: "sofa"),
        ShopCategory(id: "food", title: "category_food", symbolName: "fork.knife")
    ]
}

extension ShopCategory {
    /// The icon of a category, used on product tiles that have no photo yet.
    static func symbolName(forCategoryID categoryID: ShopCategory.ID) -> String {
        defaultCategories.first { $0.id == categoryID }?.symbolName ?? "bag"
    }
}
