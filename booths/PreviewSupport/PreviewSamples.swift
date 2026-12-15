//
//  PreviewSamples.swift
//  booths
//
//  Created by Abdullah Alater on 14/11/2026.
//

import Foundation

// Ready-made values for Xcode previews, so each `#Preview` doesn't have to build its own.
// Only previews should use these; real screens get their data from the backend.

extension Category {
    static let preview = Category(id: "clothes", title: "Clothes", symbolName: "tshirt")
}

extension Booth {
    static let preview = Booth(id: "nour-knits", name: "Nour Knits", rating: 4.9, city: "Irbid", isHomeBusiness: true)
    static let previewList = [
        Booth(id: "leo-jeans", name: "Leo Jeans", rating: 4.8, city: "Amman"),
        Booth(id: "kuwait-abayat", name: "Kuwait Abayat", rating: 4.6, city: "Amman"),
        preview
    ]
}

extension Product {
    static let preview = Product(
        id: "oversized-tee",
        name: "Oversized Tee",
        boothID: "jenzatak",
        price: 14,
        currencyCode: "JOD"
    )
}
