//
//  HomeView.swift
//  booths
//
//  Created by Abdullah Alater on 17/10/2026.
//
import SwiftUI

struct HomeView: View {
    @State private var viewModel = HomeViewModel()

    var body: some View {
        ScrollView {
            VStack(spacing: 0) {
                header
                Text("home_compass_hint")
                    .font(.subheadline)
                    .foregroundStyle(Color(.brandNavy).opacity(0.6))
                    .padding(.top, 16)
                    .padding(.bottom, 24)
                CategoryCompassView(viewModel: viewModel)
                selectedCategoryContent
                    .padding(.top, 32)
            }
            .padding(.bottom, 24)
        }
        .scrollIndicators(.hidden)
        .background(Color(.background).ignoresSafeArea())
    }

    private var header: some View {
        Image("booths_logo")
            .resizable()
            .scaledToFit()
            .frame(height: 90)
            .accessibilityLabel(Text("home_screen"))
    }

    /// Booths and trending products for the selected category.
    /// Fades and slides in again each time the category changes, just after the needle moves.
    private var selectedCategoryContent: some View {
        ZStack(alignment: .top) {
            if let category = viewModel.selectedCategory {
                let categoryName = String(localized: category.title)
                VStack(alignment: .leading, spacing: 28) {
                    HorizontalList(
                        title: Text("home_booths_in_category \(categoryName)"),
                        items: viewModel.boothsInSelectedCategory
                    ) { booth in
                        BoothCard(booth: booth)
                    }
                    HorizontalList(
                        title: Text("home_trending_in_category \(categoryName)"),
                        items: viewModel.trendingProductsInSelectedCategory
                    ) { product in
                        ProductCard(product: product, placeholderSymbolName: category.symbolName)
                    }
                }
                .id(category.id)
                .transition(.asymmetric(
                    insertion: .opacity.combined(with: .offset(y: 16)),
                    removal: .opacity
                ))
            }
        }
        .animation(.easeOut(duration: 0.35).delay(0.1), value: viewModel.selectedCategory?.id)
    }
}

#Preview("English") {
    HomeView()
}

#Preview("Arabic") {
    HomeView()
        .environment(\.locale, Locale(identifier: "ar"))
        .environment(\.layoutDirection, .rightToLeft)
}
