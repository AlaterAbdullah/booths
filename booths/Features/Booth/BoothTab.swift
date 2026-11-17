//
//  BoothTab.swift
//  booths
//
//  Created by Abdullah Alater on 18/11/2026.
//

import Foundation

/// The sections of a booth page, in display order.
enum BoothTab: CaseIterable, Identifiable {
    case products
    case about
    case reviews

    var id: Self { self }

    var title: LocalizedStringResource {
        switch self {
        case .products: "booth_tab_products"
        case .about: "booth_tab_about"
        case .reviews: "booth_tab_reviews"
        }
    }
}
