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
    static let preview = Booth(id: "nour-knits", name: "Nour Knits", categoryID: "clothes", rating: 4.9, city: "Irbid", isHomeBusiness: true)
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
    static let previewList = SampleBoothCatalog().products(in: ShopCategory.preview.id)
}
