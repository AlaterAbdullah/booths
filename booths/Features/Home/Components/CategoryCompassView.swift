//
//  CategoryCompassView.swift
//  booths
//
//  Created by Abdullah Alater on 14/11/2026.
//

import SwiftUI

/// A circular dial: categories sit on a ring and a needle points at the selected one.
struct CategoryCompassView: View {
    let viewModel: HomeViewModel
    var dialDiameter: CGFloat = 310

    private var ringRadius: CGFloat { dialDiameter / 2 - categoryButtonSize / 2 }
    private var categoryButtonSize: CGFloat { dialDiameter * 0.18 }
    private var centerBadgeDiameter: CGFloat { dialDiameter * 0.34 }
    private var needleLength: CGFloat { ringRadius - categoryButtonSize / 2 - 21 }

    var body: some View {
        ZStack {
            dashedRing
            CompassNeedleView(length: needleLength)
                .rotationEffect(viewModel.needleRotation)
                .animation(.spring(response: 0.5, dampingFraction: 0.6), value: viewModel.needleRotation)
            CompassCenterBadge(category: viewModel.selectedCategory, diameter: centerBadgeDiameter)
            categoryButtons
        }
        .frame(width: dialDiameter, height: dialDiameter)
    }

    private var dashedRing: some View {
        Circle()
            .stroke(Color(.brandNavy).opacity(0.18), style: StrokeStyle(lineWidth: 2, dash: [6, 6]))
            .padding(categoryButtonSize / 2)
    }

    private var categoryButtons: some View {
        ForEach(viewModel.categories) { category in
            CompassCategoryButton(
                category: category,
                isSelected: viewModel.isSelected(category),
                diameter: categoryButtonSize,
                onTap: { viewModel.select(category) }
            )
            .offset(ringOffset(for: viewModel.compassAngle(for: category)))
        }
    }

    /// Position on the ring for a clockwise angle measured from 12 o'clock.
    private func ringOffset(for angle: Angle) -> CGSize {
        CGSize(
            width: ringRadius * sin(angle.radians),
            height: -ringRadius * cos(angle.radians)
        )
    }
}

#Preview {
    CategoryCompassView(viewModel: HomeViewModel())
}
