//
//  HomeViewModel.swift
//  booths
//
//  Created by Abdullah Alater on 17/10/2026.
//

import SwiftUI

@Observable
final class HomeViewModel {
    let categories: [ShopCategory]
    private(set) var selectedCategory: ShopCategory?
    /// Cumulative needle angle. It is never wrapped to 0–360°, so the needle
    /// always turns the short way (e.g. from Food to Clothes it moves +60°, not -300°).
    private(set) var needleRotation: Angle = .zero

    init(categories: [ShopCategory] = ShopCategory.defaultCategories) {
        self.categories = categories
        self.selectedCategory = categories.first
    }

    func isSelected(_ category: ShopCategory) -> Bool {
        selectedCategory?.id == category.id
    }

    /// Clockwise angle of a category on the compass, measured from 12 o'clock.
    func compassAngle(for category: ShopCategory) -> Angle {
        guard let index = categories.firstIndex(where: { $0.id == category.id }) else {
            return .zero
        }
        let degreesBetweenCategories = 360.0 / Double(categories.count)
        return .degrees(Double(index) * degreesBetweenCategories)
    }

    func select(_ category: ShopCategory) {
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
