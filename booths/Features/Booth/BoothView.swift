//
//  BoothView.swift
//  booths
//
//  Created by Abdullah Alater on 18/11/2026.
//

import SwiftUI

/// A booth's page: its header, then Products, About, and Reviews tabs.
struct BoothView: View {
    @State private var viewModel: BoothViewModel
    @State private var selectedTab: BoothTab = .products

    private let productColumns = [GridItem(.flexible(), spacing: 12), GridItem(.flexible(), spacing: 12)]

    init(booth: Booth) {
        _viewModel = State(initialValue: BoothViewModel(booth: booth))
    }

    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                BoothHeader(booth: viewModel.booth, reviewCount: viewModel.reviews.count)
                BoothTabBar(selection: $selectedTab)
                selectedTabContent
            }
            .padding(16)
        }
        .background(Color(.background).ignoresSafeArea())
        .navigationBarTitleDisplayMode(.inline)
    }

    @ViewBuilder
    private var selectedTabContent: some View {
        switch selectedTab {
        case .products: products
        case .about: about
        case .reviews: reviews
        }
    }

    @ViewBuilder
    private var products: some View {
        if viewModel.products.isEmpty {
            ContentUnavailableView("booth_no_products", systemImage: "bag")
        } else {
            LazyVGrid(columns: productColumns, spacing: 20) {
                ForEach(viewModel.products) { product in
                    NavigationLink(value: product) {
                        ProductCard(product: product, placeholderSymbolName: viewModel.productPlaceholderSymbolName)
                    }
                    .buttonStyle(.plain)
                }
            }
        }
    }

    @ViewBuilder
    private var about: some View {
        if let story = viewModel.booth.story {
            Text(story)
                .font(.body)
                .foregroundStyle(Color(.brandNavy))
                .frame(maxWidth: .infinity, alignment: .leading)
        } else {
            ContentUnavailableView("booth_no_about", systemImage: "text.alignleft")
        }
    }

    @ViewBuilder
    private var reviews: some View {
        if viewModel.reviews.isEmpty {
            ContentUnavailableView("booth_no_reviews", systemImage: "star")
        } else {
            LazyVStack(spacing: 12) {
                ForEach(viewModel.reviews) { review in
                    ReviewRow(review: review)
                }
            }
        }
    }
}

#Preview {
    NavigationStack {
        BoothView(booth: .preview)
    }
}
