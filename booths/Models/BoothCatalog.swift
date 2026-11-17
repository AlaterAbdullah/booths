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
    func booth(withID boothID: Booth.ID) -> Booth?
    func products(ofBooth boothID: Booth.ID) -> [Product]
    func reviews(ofBooth boothID: Booth.ID) -> [Review]
}

/// Hard-coded booths and products used until the backend exists.
struct SampleBoothCatalog: BoothCatalog {
    private static let currencyCode = "JOD"

    func booths(in categoryID: ShopCategory.ID) -> [Booth] {
        Self.allBooths.filter { $0.categoryID == categoryID }
    }

    func booth(withID boothID: Booth.ID) -> Booth? {
        Self.allBooths.first { $0.id == boothID }
    }

    func products(ofBooth boothID: Booth.ID) -> [Product] {
        Self.allProducts.filter { $0.boothID == boothID }
    }

    func reviews(ofBooth boothID: Booth.ID) -> [Review] {
        Self.allReviews.filter { $0.boothID == boothID }
    }

    private static let allBooths: [Booth] = [
        Booth(id: "jenzatak", name: "Jenzatak", categoryID: "clothes", rating: 4.8, city: "Amman", story: "Graphic T-shirts and hoodies designed in Amman."),
        Booth(id: "leo-jeans", name: "Leo Jeans", categoryID: "clothes", rating: 4.9, city: "Amman"),
        Booth(id: "jobedu", name: "Jobedu", categoryID: "clothes", rating: 4.6, city: "Amman"),
        Booth(id: "abayatom", name: "Abayatkom", categoryID: "clothes", rating: 4.5, city: "Amman"),
        Booth(id: "step-up", name: "Foot Locker", categoryID: "shoes", rating: 4.7, city: "Amman"),
        Booth(id: "kicks-corner", name: "Kicks Corner", categoryID: "shoes", rating: 4.4, city: "Amman"),
        Booth(id: "sole-story", name: "Sole Story", categoryID: "shoes", rating: 4.8, city: "Amman"),
        Booth(id: "lulu-bags", name: "Lulu Bags", categoryID: "accessories", rating: 4.9, city: "Amman"),
        Booth(id: "time-kiosk", name: "Time Kiosk", categoryID: "accessories", rating: 4.3, city: "Amman"),
        Booth(id: "golden-thread", name: "Golden Thread", categoryID: "accessories", rating: 4.7, city: "Amman"),
        Booth(id: "oud-house", name: "Oud House", categoryID: "beauty", rating: 4.9, city: "Amman"),
        Booth(id: "glow-jar", name: "Glow Jar", categoryID: "beauty", rating: 4.6, city: "Amman"),
        Booth(id: "kohl-co", name: "Kohl & Co.", categoryID: "beauty", rating: 4.5, city: "Amman"),
        Booth(id: "nest-decor", name: "Nest Decor", categoryID: "home", rating: 4.7, city: "Amman"),
        Booth(id: "clay-pots", name: "Clay Pots", categoryID: "home", rating: 4.8, city: "Amman"),
        Booth(id: "soft-sleep", name: "Soft Sleep", categoryID: "home", rating: 4.4, city: "Amman"),
        Booth(id: "mamas-maamoul", name: "Mama's Maamoul", categoryID: "food", rating: 5.0, city: "Amman", isHomeBusiness: true),
        Booth(id: "bean-booth", name: "Bean Booth", categoryID: "food", rating: 4.6, city: "Amman"),
        Booth(id: "zaatar-kitchen", name: "Zaatar Kitchen", categoryID: "food", rating: 4.8, city: "Salt", isHomeBusiness: true),
        Booth(id: "tetas-pickles", name: "Teta's Pickles", categoryID: "food", rating: 4.9, city: "Irbid", isHomeBusiness: true),
        // Home businesses
        Booth(id: "nour-knits", name: "Nour Knits", categoryID: "clothes", rating: 4.9, city: "Irbid", story: "Hand-knitted caps and baby wear, made at home in Irbid since 2021.", isHomeBusiness: true),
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
        product("oversized-tee", "Oversized Tee", booth: "jenzatak", category: "clothes", price: 14),
        Product(
            id: "wool-beanie",
            name: "Wool Beanie",
            boothID: "nour-knits",
            categoryID: "clothes",
            price: 9,
            currencyCode: currencyCode,
            description: "Hand-knitted from soft merino wool. Warm, stretchy, and machine washable at 30°.",
            sizes: ["S", "M", "L"],
            colors: [
                ProductColor(name: "Green", hex: "0F6E56"),
                ProductColor(name: "Purple", hex: "534AB7"),
                ProductColor(name: "Rust", hex: "993C1D")
            ]
        ),
        product("baby-booties", "Baby Booties", booth: "nour-knits", category: "clothes", price: 7),
        product("pom-cap", "Pom Cap", booth: "nour-knits", category: "clothes", price: 11),
        product("knit-cardigan", "Knit Cardigan", booth: "nour-knits", category: "clothes", price: 24),
        product("linen-abaya", "Linen Abaya", booth: "abayatom", category: "clothes", price: 45),
        product("straight-jeans", "Straight Jeans", booth: "leo-jeans", category: "clothes", price: 28),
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

    private static let allReviews: [Review] = [
        Review(id: "r1", boothID: "nour-knits", authorName: "Lina", rating: 5, comment: "Beautiful quality, my son loves his beanie."),
        Review(id: "r2", boothID: "nour-knits", authorName: "Omar", rating: 5, comment: "Arrived in two days and well packed."),
        Review(id: "r3", boothID: "nour-knits", authorName: "Sara", rating: 4, comment: "Exactly like the photos. A bit small, so size up."),
        Review(id: "r4", boothID: "jenzatak", authorName: "Yazan", rating: 5, comment: "Great prints and the fabric is thick.")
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
