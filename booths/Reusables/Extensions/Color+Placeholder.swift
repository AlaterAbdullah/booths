//
//  Color+Placeholder.swift
//  booths
//
//  Created by Abdullah Alater on 14/11/2026.
//

import SwiftUI

extension Color {
    private static let placeholderPalette: [Color] = [
        Color(.brandNavy),
        Color(.brandOrange),
        Color(red: 0.06, green: 0.43, blue: 0.34),
        Color(red: 0.33, green: 0.29, blue: 0.72),
        Color(red: 0.60, green: 0.24, blue: 0.11),
        Color(red: 0.60, green: 0.21, blue: 0.34)
    ]

    /// A stable color for items that have no image yet: the same seed always gives the same color.
    /// (`String.hashValue` changes on every launch, so the seed's characters are summed instead.)
    static func placeholder(seed: String) -> Color {
        let stableHash = seed.unicodeScalars.reduce(0) { $0 + Int($1.value) }
        return placeholderPalette[stableHash % placeholderPalette.count]
    }
}
