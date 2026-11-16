//
//  Booth.swift
//  booths
//
//  Created by Abdullah Alater on 14/11/2026.
//

import Foundation

/// A business that sells on Booths (a store, brand, or home business).
struct Booth: Identifiable {
    let id: String
    let name: String
    let categoryID: ShopCategory.ID
    let rating: Double
    var logoURL: URL? = nil
}
