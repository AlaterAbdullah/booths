//
//  ProductColorPicker.swift
//  booths
//
//  Created by Abdullah Alater on 18/11/2026.
//

import SwiftUI

/// Round color swatches; the chosen one gets an orange ring and its name is shown in the title.
struct ProductColorPicker: View {
    let colors: [ProductColor]
    @Binding var selection: ProductColor?

    private let swatchDiameter: CGFloat = 32

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack(spacing: 6) {
                Text("product_color")
                    .font(.subheadline.weight(.semibold))
                if let selection {
                    Text(verbatim: selection.name)
                        .font(.subheadline)
                        .foregroundStyle(Color(.brandNavy).opacity(0.6))
                }
            }
            HStack(spacing: 14) {
                ForEach(colors, id: \.self) { color in
                    swatch(color)
                }
            }
        }
        .foregroundStyle(Color(.brandNavy))
    }

    private func swatch(_ color: ProductColor) -> some View {
        let isSelected = selection == color
        return Button {
            selection = color
        } label: {
            Circle()
                .fill(Color(hex: color.hex))
                .frame(width: swatchDiameter, height: swatchDiameter)
                .padding(3)
                .overlay(Circle().stroke(isSelected ? Color(.brandOrange) : Color(.brandNavy).opacity(0.15), lineWidth: isSelected ? 2 : 1))
        }
        .buttonStyle(.plain)
        .accessibilityLabel(Text(verbatim: color.name))
        .accessibilityAddTraits(isSelected ? .isSelected : [])
    }
}

#Preview {
    @Previewable @State var selection: ProductColor?
    ProductColorPicker(
        colors: [ProductColor(name: "Green", hex: "0F6E56"), ProductColor(name: "Rust", hex: "993C1D")],
        selection: $selection
    )
}
