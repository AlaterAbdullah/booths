//
//  ShopCategory.swift
//  booths
//
//  Created by Abdullah Alater on 14/11/2026.
//

import Foundation

struct ShopCategory: Identifiable {
    let id: String
    /// Already in the user's language: the backend picks Arabic or English.
    let title: String
    let symbolName: String
}
