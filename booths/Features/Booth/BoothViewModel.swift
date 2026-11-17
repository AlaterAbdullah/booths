//
//  BoothViewModel.swift
//  booths
//
//  Created by Abdullah Alater on 18/11/2026.
//

import Foundation

@Observable
final class BoothViewModel {
    let booth: Booth
    let products: [Product]
    let reviews: [Review]

    init(booth: Booth, catalog: BoothCatalog = SampleBoothCatalog()) {
        self.booth = booth
        self.products = catalog.products(ofBooth: booth.id)
        self.reviews = catalog.reviews(ofBooth: booth.id)
    }

    /// The booth's category icon, shown on product tiles that have no photo yet.
    var productPlaceholderSymbolName: String {
        ShopCategory.defaultCategories.first { $0.id == booth.categoryID }?.symbolName ?? "bag"
    }
}
