//
//  BoothCatalog.swift
//  booths
//
//  Created by Abdullah Alater on 14/11/2026.
//

import Foundation

//Temporary file until back end returns booths and products
/// Where booths and products come from. Today it's sample data;
/// later a backend-powered type will conform to the same protocol.
protocol BoothCatalog {
    func booths(in categoryID: ShopCategory.ID) -> [Booth]
    func products(in categoryID: ShopCategory.ID) -> [Product]
}

/// Hard-coded booths and products used until the backend exists.
struct SampleBoothCatalog: BoothCatalog {
    private static let currencyCode = "JOD"

    func booths(in categoryID: ShopCategory.ID) -> [Booth] {
        Self.allBooths.filter { $0.categoryID == categoryID }
    }

    func products(in categoryID: ShopCategory.ID) -> [Product] {
        Self.allProducts.filter { $0.categoryID == categoryID }
    }

    private static let allBooths: [Booth] = [
        Booth(id: "jenzatak", name: "Jenzatak", categoryID: "clothes", rating: 4.8),
        Booth(id: "leo-jeans", name: "Leo Jeans", categoryID: "clothes", rating: 4.9),
        Booth(id: "jobedu", name: "Jobedu", categoryID: "clothes", rating: 4.6),
        Booth(id: "abayatom", name: "Abayatkom", categoryID: "clothes", rating: 4.5),
        Booth(id: "step-up", name: "Foot Locker", categoryID: "shoes", rating: 4.7),
        Booth(id: "kicks-corner", name: "Kicks Corner", categoryID: "shoes", rating: 4.4),
        Booth(id: "sole-story", name: "Sole Story", categoryID: "shoes", rating: 4.8),
        Booth(id: "lulu-bags", name: "Lulu Bags", categoryID: "accessories", rating: 4.9),
        Booth(id: "time-kiosk", name: "Time Kiosk", categoryID: "accessories", rating: 4.3),
        Booth(id: "golden-thread", name: "Golden Thread", categoryID: "accessories", rating: 4.7),
        Booth(id: "oud-house", name: "Oud House", categoryID: "beauty", rating: 4.9),
        Booth(id: "glow-jar", name: "Glow Jar", categoryID: "beauty", rating: 4.6),
        Booth(id: "kohl-co", name: "Kohl & Co.", categoryID: "beauty", rating: 4.5),
        Booth(id: "nest-decor", name: "Nest Decor", categoryID: "home", rating: 4.7),
        Booth(id: "clay-pots", name: "Clay Pots", categoryID: "home", rating: 4.8),
        Booth(id: "soft-sleep", name: "Soft Sleep", categoryID: "home", rating: 4.4),
        Booth(id: "mamas-maamoul", name: "Mama's Maamoul", categoryID: "food", rating: 5.0, city: "Amman", isHomeBusiness: true),
        Booth(id: "bean-booth", name: "Bean Booth", categoryID: "food", rating: 4.6),
        Booth(id: "zaatar-kitchen", name: "Zaatar Kitchen", categoryID: "food", rating: 4.8, city: "Salt", isHomeBusiness: true),
        Booth(id: "tetas-pickles", name: "Teta's Pickles", categoryID: "food", rating: 4.9, city: "Irbid", isHomeBusiness: true),
        // Home businesses
        Booth(id: "nour-knits", name: "Nour Knits", categoryID: "clothes", rating: 4.9, city: "Irbid", isHomeBusiness: true),
        Booth(id: "little-loom", name: "Little Loom", categoryID: "clothes", rating: 4.7, city: "Amman", isHomeBusiness: true),
        Booth(id: "mira-modest", name: "Mira Modest", categoryID: "clothes", rating: 4.8, city: "Zarqa", isHomeBusiness: true),
        Booth(id: "sole-sisters", name: "Sole Sisters", categoryID: "shoes", rating: 4.6, city: "Amman", isHomeBusiness: true),
        Booth(id: "hand-stitch", name: "Hand Stitch", categoryID: "shoes", rating: 4.8, city: "Madaba", isHomeBusiness: true),
        Booth(id: "beads-by-rana", name: "Beads by Rana", categoryID: "accessories", rating: 4.9, city: "Zarqa", isHomeBusiness: true),
        Booth(id: "mira-crafts", name: "Mira Crafts", categoryID: "accessories", rating: 4.5, city: "Amman", isHomeBusiness: true),
        Booth(id: "olive-soap", name: "Olive Soap Co.", categoryID: "beauty", rating: 4.8, city: "Ajloun", isHomeBusiness: true),
        Booth(id: "henna-house", name: "Henna House", categoryID: "beauty", rating: 4.7, city: "Madaba", isHomeBusiness: true),
        Booth(id: "woven-nest", name: "Woven Nest", categoryID: "home", rating: 4.9, city: "Karak", isHomeBusiness: true),
        Booth(id: "clay-hands", name: "Clay Hands", categoryID: "home", rating: 4.6, city: "Amman", isHomeBusiness: true)
    ]

    private static let allProducts: [Product] = [
        product("oversized-tee", "Oversized Tee", booth: "urban-tee", category: "clothes", price: 14),
        product("wool-beanie", "Wool Beanie", booth: "nour-knits", category: "clothes", price: 9),
        product("linen-abaya", "Linen Abaya", booth: "sahara-wear", category: "clothes", price: 45),
        product("straight-jeans", "Straight Jeans", booth: "denim-lab", category: "clothes", price: 28),
        product("white-sneakers", "White Sneakers", booth: "step-up", category: "shoes", price: 39),
        product("retro-runners", "Retro Runners", booth: "kicks-corner", category: "shoes", price: 52),
        product("leather-sandals", "Leather Sandals", booth: "sole-story", category: "shoes", price: 22),
        product("tote-bag", "Canvas Tote", booth: "lulu-bags", category: "accessories", price: 18),
        product("classic-watch", "Classic Watch", booth: "time-kiosk", category: "accessories", price: 65),
        product("gold-bracelet", "Gold Bracelet", booth: "golden-thread", category: "accessories", price: 35),
        product("oud-perfume", "Oud Perfume", booth: "oud-house", category: "beauty", price: 40),
        product("rose-serum", "Rose Serum", booth: "glow-jar", category: "beauty", price: 16),
        product("kohl-pencil", "Kohl Pencil", booth: "kohl-co", category: "beauty", price: 6),
        product("woven-basket", "Woven Basket", booth: "nest-decor", category: "home", price: 12),
        product("clay-vase", "Clay Vase", booth: "clay-pots", category: "home", price: 20),
        product("cotton-sheets", "Cotton Sheets", booth: "soft-sleep", category: "home", price: 33),
        product("date-maamoul", "Date Maamoul Box", booth: "mamas-maamoul", category: "food", price: 8),
        product("cardamom-coffee", "Cardamom Coffee", booth: "bean-booth", category: "food", price: 7),
        product("zaatar-mix", "Zaatar Mix", booth: "zaatar-kitchen", category: "food", price: 5)
    ]

    private static func product(
        _ id: String,
        _ name: String,
        booth boothID: Booth.ID,
        category categoryID: ShopCategory.ID,
        price: Decimal
    ) -> Product {
        Product(id: id, name: name, boothID: boothID, categoryID: categoryID, price: price, currencyCode: currencyCode)
    }
}
