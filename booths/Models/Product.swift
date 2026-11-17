//
//  Product.swift
//  booths
//
//  Created by Abdullah Alater on 14/11/2026.
//

import Foundation

struct Product: Identifiable, Hashable {
    let id: String
    let name: String
    let boothID: Booth.ID
    let categoryID: ShopCategory.ID
    let price: Decimal
    let currencyCode: String
    var description: String? = nil
    /// Sizes the shopper must choose from, e.g. ["S", "M", "L"]. Empty when the product has one size.
    var sizes: [String] = []
    /// Colors the shopper must choose from. Empty when the product comes in one color.
    var colors: [ProductColor] = []
    /// Photos in display order. Empty until the booth uploads them.
    var imageURLs: [URL] = []
}

extension Product {
    /// The price for display, without trailing zeros: "JOD 14" rather than "JOD 14.000", but "JOD 2.5" stays.
    var formattedPrice: String {
        price.formatted(.currency(code: currencyCode).precision(.fractionLength(0...3)))
    }
}
