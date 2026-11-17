//
//  ProductSizePicker.swift
//  booths
//
//  Created by Abdullah Alater on 18/11/2026.
//

import SwiftUI

/// A row of size chips; the chosen one turns navy.
struct ProductSizePicker: View {
    let sizes: [String]
    @Binding var selection: String?

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("product_size")
                .font(.subheadline.weight(.semibold))
            HStack(spacing: 8) {
                ForEach(sizes, id: \.self) { size in
                    sizeChip(size)
                }
            }
        }
        .foregroundStyle(Color(.brandNavy))
    }

    private func sizeChip(_ size: String) -> some View {
        let isSelected = selection == size
        return Button {
            selection = size
        } label: {
            Text(size)
                .font(.subheadline.weight(.medium))
                .frame(minWidth: 44, minHeight: 36)
                .padding(.horizontal, 6)
                .foregroundStyle(isSelected ? .white : Color(.brandNavy))
                .background(RoundedRectangle(cornerRadius: 10).fill(isSelected ? Color(.brandNavy) : .white))
                .overlay(RoundedRectangle(cornerRadius: 10).stroke(Color(.brandNavy).opacity(isSelected ? 0 : 0.15)))
        }
        .buttonStyle(.plain)
        .accessibilityAddTraits(isSelected ? .isSelected : [])
    }
}

#Preview {
    @Previewable @State var selection: String? = "M"
    ProductSizePicker(sizes: ["S", "M", "L"], selection: $selection)
}
