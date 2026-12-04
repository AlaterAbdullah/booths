//
//  HomeViewModel.swift
//  booths
//
//  Created by Abdullah Alater on 17/10/2026.
//

import SwiftUI

@Observable
final class HomeViewModel {
    enum CategoriesState {
        case loading
        case loaded
        case failed
    }

    private(set) var categories: [Category] = []
    private(set) var categoriesState: CategoriesState = .loading
    private(set) var selectedCategory: Category?
    private(set) var needleRotation: Angle = .zero
    private let catalog: BoothCatalog

    init(catalog: BoothCatalog = SampleBoothCatalog()) {
        self.catalog = catalog
    }

    /// Loads the compass categories once. Does nothing if they're already loaded.
    func loadCategories() async {
        guard categories.isEmpty else { return }
        categoriesState = .loading
        do {
            categories = try await CategoryService.fetchCategories()
            selectedCategory = categories.first
            categoriesState = .loaded
        } catch {
            categoriesState = .failed
        }
    }

    /// Shops and brands in the selected category (home businesses have their own row).
    var shopsInSelectedCategory: [Booth] {
        boothsInSelectedCategory.filter { !$0.isHomeBusiness }
    }

    var homeBusinessesInSelectedCategory: [Booth] {
        boothsInSelectedCategory.filter(\.isHomeBusiness)
    }

    private var boothsInSelectedCategory: [Booth] {
        guard let selectedCategory else { return [] }
        return catalog.booths(in: selectedCategory.id)
    }

    func isSelected(_ category: Category) -> Bool {
        selectedCategory?.id == category.id
    }

    /// Clockwise angle of a category on the compass, measured from 12 o'clock.
    func compassAngle(for category: Category) -> Angle {
        guard let index = categories.firstIndex(where: { $0.id == category.id }) else {
            return .zero
        }
        let degreesBetweenCategories = 360.0 / Double(categories.count)
        return .degrees(Double(index) * degreesBetweenCategories)
    }

    func select(_ category: Category) {
        guard !isSelected(category) else { return }
        selectedCategory = category
        rotateNeedle(toward: compassAngle(for: category))
    }

    private func rotateNeedle(toward targetAngle: Angle) {
        let currentDegrees = needleRotation.degrees
        let rawDifference = (targetAngle.degrees - currentDegrees).truncatingRemainder(dividingBy: 360)
        let shortestDifference = rawDifference > 180 ? rawDifference - 360
            : rawDifference < -180 ? rawDifference + 360
            : rawDifference
        needleRotation = .degrees(currentDegrees + shortestDifference)
    }
}
