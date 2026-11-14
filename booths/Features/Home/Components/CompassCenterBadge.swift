//
//  CompassCenterBadge.swift
//  booths
//
//  Created by Abdullah Alater on 14/11/2026.
//

import SwiftUI

/// The navy circle in the middle of the compass showing the selected category.
struct CompassCenterBadge: View {
    let category: ShopCategory?
    let diameter: CGFloat

    var body: some View {
        VStack(spacing: 4) {
            if let category {
                Image(systemName: category.symbolName)
                    .font(.system(size: diameter * 0.22, weight: .semibold))
                    .foregroundStyle(Color(.brandOrange))
                Text(category.title)
                    .font(.system(size: diameter * 0.13, weight: .semibold))
                    .foregroundStyle(.white)
                    .lineLimit(1)
                    .minimumScaleFactor(0.6)
            }
        }
        .padding(diameter * 0.12)
        .frame(width: diameter, height: diameter)
        .background(Circle().fill(Color(.brandNavy)))
        .contentTransition(.opacity)
        .animation(.easeInOut(duration: 0.25), value: category?.id)
    }
}

#Preview {
    CompassCenterBadge(
        category: ShopCategory(id: "clothes", title: "category_clothes", symbolName: "tshirt"),
        diameter: 120)
}
