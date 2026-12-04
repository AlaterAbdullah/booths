//
//  ProductGallery.swift
//  booths
//
//  Created by Abdullah Alater on 18/11/2026.
//

import SwiftUI

/// The product's photos, swiped sideways with page dots. Shows one placeholder tile while there are no photos.
struct ProductGallery: View {
    let product: Product

    /// SF Symbol shown on the placeholder page while the product has no photos.
    private let placeholderSymbolName = "bag"

    private let height: CGFloat = 360

    var body: some View {
        TabView {
            if product.imageURLs.isEmpty {
                placeholderPage
            } else {
                ForEach(product.imageURLs, id: \.self) { imageURL in
                    AsyncImage(url: imageURL) { image in
                        image.resizable().scaledToFill()
                    } placeholder: {
                        placeholderPage
                    }
                }
            }
        }
        .tabViewStyle(.page)
        .frame(height: height)
        .clipped()
        .accessibilityHidden(true)
    }

    private var placeholderPage: some View {
        Image(systemName: placeholderSymbolName)
            .font(.system(size: 90, weight: .medium))
            .foregroundStyle(.white.opacity(0.9))
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(Color.placeholder(seed: product.id))
    }
}

#Preview {
    ProductGallery(product: .preview)
}
