//
//  HorizontalList.swift
//  booths
//
//  Created by Abdullah Alater on 14/11/2026.
//

import SwiftUI

/// A titled row of cards that scrolls sideways and snaps to each card.
/// Shows nothing when there are no items.
struct HorizontalList<Item: Identifiable, Card: View>: View {
    let title: Text
    let items: [Item]
    @ViewBuilder let card: (Item) -> Card

    private let horizontalInset: CGFloat = 16

    var body: some View {
        if !items.isEmpty {
            VStack(alignment: .leading, spacing: 12) {
                title
                    .font(.headline)
                    .foregroundStyle(Color(.brandNavy))
                    .padding(.horizontal, horizontalInset)
                ScrollView(.horizontal) {
                    HStack(alignment: .top, spacing: 12) {
                        ForEach(items) { item in
                            card(item)
                        }
                    }
                    .scrollTargetLayout()
                }
                .contentMargins(.horizontal, horizontalInset, for: .scrollContent)
                .scrollTargetBehavior(.viewAligned)
                .scrollIndicators(.hidden)
            }
        }
    }
}

#Preview("Booths") {
    HorizontalList(
        title: Text(verbatim: "Clothes booths"),
        items: Booth.previewList)
    { booth in
        BoothCard(booth: booth)
    }
}

#Preview("Products") {
    HorizontalList(
        title: Text(verbatim: "Trending in Clothes"),
        items: Product.previewList)
    { product in
        ProductCard(product: product, placeholderSymbolName: ShopCategory.preview.symbolName)
    }
}
