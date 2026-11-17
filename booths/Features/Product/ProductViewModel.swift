//
//  ProductViewModel.swift
//  booths
//
//  Created by Abdullah Alater on 18/11/2026.
//

import Foundation

@Observable
final class ProductViewModel {
    let product: Product
    /// The booth selling this product, for the row that links to its page.
    let booth: Booth?

    var selectedSize: String? {
        didSet { isAddedToCart = false }
    }
    var selectedColor: ProductColor? {
        didSet { isAddedToCart = false }
    }
    private(set) var isAddedToCart = false

    init(product: Product, catalog: BoothCatalog = SampleBoothCatalog()) {
        self.product = product
        self.booth = catalog.booth(withID: product.boothID)
    }

    var placeholderSymbolName: String {
        ShopCategory.symbolName(forCategoryID: product.categoryID)
    }

    private var isSizeMissing: Bool { !product.sizes.isEmpty && selectedSize == nil }
    private var isColorMissing: Bool { !product.colors.isEmpty && selectedColor == nil }

    var canAddToCart: Bool { !isSizeMissing && !isColorMissing }

    /// The button's words tell the shopper what is still missing before they can add the product.
    var addToCartTitle: LocalizedStringResource {
        if isSizeMissing { return "product_choose_size" }
        if isColorMissing { return "product_choose_color" }
        return isAddedToCart ? "product_added_to_cart" : "product_add_to_cart"
    }

    func addToCart() {
        guard canAddToCart else { return }
        // The real cart arrives with the Cart feature; for now the button confirms the choice.
        isAddedToCart = true
    }
}
