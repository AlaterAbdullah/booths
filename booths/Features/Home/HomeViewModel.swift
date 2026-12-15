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

    enum BoothsState {
        case loading
        case loaded([Booth])
        case failed
    }

    private(set) var categories: [Category] = []
    private(set) var categoriesState: CategoriesState = .loading
    private(set) var selectedCategory: Category?
    private(set) var needleRotation: Angle = .zero
    private(set) var boothsState: BoothsState = .loading
    /// Booths already fetched, so going back to a category is instant.
    private var boothsByCategory: [Category.ID: [Booth]] = [:]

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

    /// Loads the selected category's booths, or reuses them if they were fetched before.
    func loadBoothsForSelectedCategory() async {
        guard let category = selectedCategory else { return }
        if let cached = boothsByCategory[category.id] {
            boothsState = .loaded(cached)
            return
        }
        boothsState = .loading
        do {
            let booths = try await BoothService.fetchBooths(inCategory: category.id)
            boothsByCategory[category.id] = booths
            // The shopper may have moved to another category while this was loading.
            guard selectedCategory?.id == category.id else { return }
            boothsState = .loaded(booths)
        } catch {
            guard selectedCategory?.id == category.id, !Task.isCancelled else { return }
            boothsState = .failed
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
        guard case .loaded(let booths) = boothsState else { return [] }
        return booths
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
