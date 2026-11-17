//
//  ProductView.swift
//  booths
//
//  Created by Abdullah Alater on 18/11/2026.
//

import SwiftUI

/// A product's page: photos, name and price, its booth, size and color choices,
/// the description, and an "Add to cart" button pinned to the bottom.
struct ProductView: View {
    @State private var viewModel: ProductViewModel

    init(product: Product) {
        _viewModel = State(initialValue: ProductViewModel(product: product))
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 0) {
                ProductGallery(product: viewModel.product, placeholderSymbolName: viewModel.placeholderSymbolName)
                details
                    .padding(16)
            }
        }
        .background(Color(.background).ignoresSafeArea())
        .navigationBarTitleDisplayMode(.inline)
        .safeAreaInset(edge: .bottom) {
            addToCartButton
        }
    }

    private var details: some View {
        VStack(alignment: .leading, spacing: 20) {
            nameAndPrice
            if let booth = viewModel.booth {
                boothRow(booth)
            }
            if !viewModel.product.sizes.isEmpty {
                ProductSizePicker(sizes: viewModel.product.sizes, selection: $viewModel.selectedSize)
            }
            if !viewModel.product.colors.isEmpty {
                ProductColorPicker(colors: viewModel.product.colors, selection: $viewModel.selectedColor)
            }
            if let description = viewModel.product.description {
                Text(description)
                    .font(.body)
                    .foregroundStyle(Color(.brandNavy).opacity(0.8))
            }
        }
    }

    private var nameAndPrice: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(viewModel.product.name)
                .font(.title2.weight(.bold))
                .foregroundStyle(Color(.brandNavy))
            Text(viewModel.product.formattedPrice)
                .font(.title3.weight(.semibold))
                .foregroundStyle(Color(.brandOrange))
        }
    }

    /// Tapping the booth opens its page.
    private func boothRow(_ booth: Booth) -> some View {
        NavigationLink(value: booth) {
            HStack(spacing: 10) {
                BoothLogo(booth: booth, diameter: 36)
                VStack(alignment: .leading, spacing: 2) {
                    Text(booth.name)
                        .font(.subheadline.weight(.semibold))
                    if let city = booth.city {
                        Text(verbatim: city)
                            .font(.caption)
                            .foregroundStyle(Color(.brandNavy).opacity(0.6))
                    }
                }
                Spacer()
                Image(systemName: "chevron.forward")
                    .font(.footnote.weight(.semibold))
                    .foregroundStyle(Color(.brandNavy).opacity(0.4))
            }
            .foregroundStyle(Color(.brandNavy))
            .padding(10)
            .background(RoundedRectangle(cornerRadius: 14).fill(.white))
            .overlay(RoundedRectangle(cornerRadius: 14).stroke(Color(.brandNavy).opacity(0.08)))
        }
        .buttonStyle(.plain)
    }

    private var addToCartButton: some View {
        Button(action: viewModel.addToCart) {
            Text(viewModel.addToCartTitle)
                .font(.headline)
                .foregroundStyle(.white)
                .frame(maxWidth: .infinity, minHeight: 52)
                .background(
                    RoundedRectangle(cornerRadius: 14)
                        .fill(viewModel.isAddedToCart ? Color(.brandNavy) : Color(.brandOrange))
                )
                .opacity(viewModel.canAddToCart ? 1 : 0.5)
        }
        .buttonStyle(.plain)
        .disabled(!viewModel.canAddToCart)
        .padding(.horizontal, 16)
        .padding(.vertical, 8)
        // Solid strip so the faded (disabled) button never shows the page scrolling behind it.
        .background(Color(.background))
        .animation(.easeInOut(duration: 0.2), value: viewModel.isAddedToCart)
        .sensoryFeedback(.success, trigger: viewModel.isAddedToCart) { _, isAdded in isAdded }
    }
}

#Preview {
    NavigationStack {
        ProductView(product: SampleBoothCatalog().products(ofBooth: "nour-knits")[0])
    }
}
