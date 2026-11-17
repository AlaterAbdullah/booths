//
//  ProductCard.swift
//  booths
//
//  Created by Abdullah Alater on 14/11/2026.
//

import SwiftUI

/// A product photo (or placeholder tile) with its name and price underneath.
struct ProductCard: View {
    let product: Product
    /// SF Symbol shown on the placeholder tile while the product has no photo.
    let placeholderSymbolName: String

    private let imageSide: CGFloat = 124

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            productImage
            Text(product.name)
                .font(.subheadline.weight(.medium))
                .foregroundStyle(Color(.brandNavy))
                .lineLimit(1)
            Text(product.formattedPrice)
                .font(.subheadline.weight(.semibold))
                .foregroundStyle(Color(.brandOrange))
        }
        .frame(width: imageSide)
        .accessibilityElement(children: .combine)
    }

    private var productImage: some View {
        Group {
            if let imageURL = product.imageURLs.first {
                AsyncImage(url: imageURL) { image in
                    image.resizable().scaledToFill()
                } placeholder: {
                    placeholderTile
                }
            } else {
                placeholderTile
            }
        }
        .frame(width: imageSide, height: imageSide)
        .clipShape(RoundedRectangle(cornerRadius: 16))
    }

    private var placeholderTile: some View {
        Image(systemName: placeholderSymbolName)
            .font(.system(size: imageSide * 0.32, weight: .medium))
            .foregroundStyle(.white.opacity(0.9))
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(Color.placeholder(seed: product.id))
    }
}

#Preview {
    ProductCard(product: .preview, placeholderSymbolName: ShopCategory.preview.symbolName)
}
