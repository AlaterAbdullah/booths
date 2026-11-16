//
//  CompassCategoryButton.swift
//  booths
//
//  Created by Abdullah Alater on 14/11/2026.
//

import SwiftUI

/// A round category icon placed on the compass ring.
struct CompassCategoryButton: View {
    let category: ShopCategory
    let isSelected: Bool
    let diameter: CGFloat
    let onTap: () -> Void

    var body: some View {
        Button(action: onTap) {
            Image(systemName: category.symbolName)
                .font(.system(size: diameter * 0.4, weight: .medium))
                .foregroundStyle(isSelected ? Color.white : Color(.brandNavy))
                .frame(width: diameter, height: diameter)
                .background(Circle().fill(isSelected ? Color(.brandOrange) : Color.white))
                .overlay(Circle().stroke(Color(.brandNavy).opacity(isSelected ? 0 : 0.12), lineWidth: 1))
                .scaleEffect(isSelected ? 1.1 : 1)
                .animation(.easeInOut(duration: 0.25), value: isSelected)
        }
        .buttonStyle(.plain)
        .accessibilityLabel(Text(category.title))
        .accessibilityAddTraits(isSelected ? .isSelected : [])
    }
}

#Preview {
    HStack(spacing: 24) {
        CompassCategoryButton(category: .preview, isSelected: false, diameter: 56, onTap: {})
        CompassCategoryButton(category: .preview, isSelected: true, diameter: 56, onTap: {})
    }
    .padding()
}
