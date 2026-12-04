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
    let price: Decimal
    let currencyCode: String
    var description: String? = nil
    var sizes: [String] = []
    var colors: [ProductColor] = []
    var imageURLs: [URL] = []
}

extension Product {
    /// The price for display, without trailing zeros: "JOD 14" rather than "JOD 14.000", but "JOD 2.5" stays.
    var formattedPrice: String {
        price.formatted(.currency(code: currencyCode).precision(.fractionLength(0...3)))
    }
}
