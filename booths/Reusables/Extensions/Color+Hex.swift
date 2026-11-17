//
//  Color+Hex.swift
//  booths
//
//  Created by Abdullah Alater on 18/11/2026.
//

import SwiftUI

extension Color {
    /// A color from six hex digits such as "0F6E56". Invalid input gives black.
    init(hex: String) {
        let value = UInt32(hex, radix: 16) ?? 0
        self.init(
            red: Double((value >> 16) & 0xFF) / 255,
            green: Double((value >> 8) & 0xFF) / 255,
            blue: Double(value & 0xFF) / 255
        )
    }
}
