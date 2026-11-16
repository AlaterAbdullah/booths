//
//  Product.swift
//  booths
//
//  Created by Abdullah Alater on 14/11/2026.
//

import Foundation

struct Product: Identifiable {
    let id: String
    let name: String
    let boothID: Booth.ID
    let categoryID: ShopCategory.ID
    let price: Decimal
    let currencyCode: String
    var imageURL: URL? = nil
}
