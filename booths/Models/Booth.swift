//
//  Booth.swift
//  booths
//
//  Created by Abdullah Alater on 14/11/2026.
//

import Foundation

/// A business that sells on Booths (a store, brand, or home business).
struct Booth: Identifiable, Hashable {
    let id: String
    let name: String
    let categoryID: ShopCategory.ID
    let rating: Double
    var city: String? = nil
    var story: String? = nil
    var isHomeBusiness: Bool = false
    var logoURL: URL? = nil
    var coverURL: URL? = nil
}
