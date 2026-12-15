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
        NavigationStack {
            content
                .toolbar(.hidden, for: .navigationBar)
                .navigationDestination(for: Booth.self) { booth in
                    BoothView(booth: booth)
                }
                .navigationDestination(for: Product.self) { product in
                    ProductView(product: product)
                }
        }
    }

    private var content: some View {
        ScrollView {
            VStack(spacing: 0) {
                header
                categoriesSection
            }
            .padding(.bottom, 24)
        }
        .scrollIndicators(.hidden)
        .background(Color(.background).ignoresSafeArea())
        .task { await viewModel.loadCategories() }
    }

    /// The compass and its booths once categories arrive; a spinner while loading; a retry message if loading failed.
    @ViewBuilder
    private var categoriesSection: some View {
        switch viewModel.categoriesState {
        case .loading:
            ProgressView()
                .controlSize(.large)
                .tint(Color(.brandOrange))
                .frame(height: 310)
        case .loaded:
        Text("home_compass_hint")
            .font(.subheadline)
            .foregroundStyle(Color(.brandNavy).opacity(0.6))
            .padding(.top, 16)
            .padding(.bottom, 24)
        CategoryCompassView(viewModel: viewModel)
        selectedCategoryContent
            .padding(.top, 32)
            .task(id: viewModel.selectedCategory?.id) {
                await viewModel.loadBoothsForSelectedCategory()
            }
        case .failed:
            ContentUnavailableView {
                Label("home_categories_failed_title", systemImage: "wifi.exclamationmark")
            } description: {
                Text("home_categories_failed_message")
            } actions: {
                Button("home_try_again") {
                    Task { await viewModel.loadCategories() }
                }
                .buttonStyle(.borderedProminent)
                .tint(Color(.brandOrange))
            }
            .foregroundStyle(Color(.brandNavy))
        }
    }

    private var header: some View {
        Image("booths_logo")
            .resizable()
            .scaledToFit()
            .frame(height: 90)
            .accessibilityLabel(Text("home_screen"))
    }

    /// Shops, then home businesses, for the selected category.
    /// Fades and slides in again each time the category changes, just after the needle moves.
    private var selectedCategoryContent: some View {
        ZStack(alignment: .top) {
            if let category = viewModel.selectedCategory {
                boothsContent(categoryName: category.title)
                    .id(category.id)
                    .transition(.asymmetric(
                        insertion: .opacity.combined(with: .offset(y: 16)),
                        removal: .opacity
                    ))
            }
        }
        .animation(.easeOut(duration: 0.35).delay(0.1), value: viewModel.selectedCategory?.id)
    }

    /// A spinner while the booths load, the two booth rows once they arrive, or a retry button if loading failed.
    @ViewBuilder
    private func boothsContent(categoryName: String) -> some View {
        switch viewModel.boothsState {
        case .loading:
            ProgressView()
                .tint(Color(.brandOrange))
                .frame(maxWidth: .infinity, minHeight: 120)
        case .loaded:
            VStack(alignment: .leading, spacing: 28) {
                HorizontalList(
                    title: Text("home_booths_in_category \(categoryName)"),
                    items: viewModel.shopsInSelectedCategory
                ) { booth in
                    NavigationLink(value: booth) {
                        BoothCard(booth: booth)
                    }
                    .buttonStyle(.plain)
                }
                HorizontalList(
                    title: Text("home_home_businesses_in_category \(categoryName)"),
                    items: viewModel.homeBusinessesInSelectedCategory
                ) { booth in
                    NavigationLink(value: booth) {
                        BoothWideCard(booth: booth)
                    }
                    .buttonStyle(.plain)
                }
            }
        case .failed:
            VStack(spacing: 12) {
                Text("home_categories_failed_message")
                    .font(.subheadline)
                    .foregroundStyle(Color(.brandNavy).opacity(0.6))
                Button("home_try_again") {
                    Task { await viewModel.loadBoothsForSelectedCategory() }
                }
                .buttonStyle(.borderedProminent)
                .tint(Color(.brandOrange))
            }
            .frame(maxWidth: .infinity, minHeight: 120)
        }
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
