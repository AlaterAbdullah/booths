//
//  ProductColor.swift
//  booths
//
//  Created by Abdullah Alater on 18/11/2026.
//

import Foundation

/// One color a product comes in: the name shoppers read and the hex value used to draw its swatch.
struct ProductColor: Hashable {
    let name: String
    /// Six hex digits without "#", e.g. "0F6E56".
    let hex: String
}
