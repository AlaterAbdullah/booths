//
//  PreviewSamples.swift
//  booths
//
//  Created by Abdullah Alater on 14/11/2026.
//

import Foundation

// Ready-made values for Xcode previews, so each `#Preview` doesn't have to build its own.
// Only previews should use these; real screens get their data from `BoothCatalog`.

extension ShopCategory {
    static let preview = defaultCategories[0]
}

extension Booth {
    static let preview = Booth(id: "urban-tee", name: "Urban Tee", categoryID: "clothes", rating: 4.8)
    static let previewList = SampleBoothCatalog().booths(in: ShopCategory.preview.id)
}

extension Product {
    static let preview = Product(
        id: "oversized-tee",
        name: "Oversized Tee",
        boothID: "urban-tee",
        categoryID: "clothes",
        price: 14,
        currencyCode: "JOD"
    )
    static let previewList = SampleBoothCatalog().trendingProducts(in: ShopCategory.preview.id)
}
