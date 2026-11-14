//
//  AppTab.swift
//  booths
//
//  Created by Abdullah Alater on 14/11/2026.
//

import Foundation

/// The five destinations in the bottom tab bar, in display order.
enum AppTab: String, CaseIterable, Identifiable {
    case home
    case explore
    case following
    case cart
    case profile

    var id: String { rawValue }

    var title: LocalizedStringResource {
        switch self {
        case .home: "tab_home"
        case .explore: "tab_explore"
        case .following: "tab_following"
        case .cart: "tab_cart"
        case .profile: "tab_profile"
        }
    }

    var symbolName: String {
        switch self {
        case .home: "safari"
        case .explore: "flame"
        case .following: "storefront"
        case .cart: "bag"
        case .profile: "person"
        }
    }
}
