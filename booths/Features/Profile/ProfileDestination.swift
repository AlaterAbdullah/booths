//
//  ProfileDestination.swift
//  booths
//
//  Created by Abdullah Alater on 18/11/2026.
//

import Foundation

/// The screens the profile opens. Each shows "Coming soon" until its feature is built.
enum ProfileDestination: Hashable {
    case orders
    case saved
    case addresses
    case reviews
    case notifications
    case openBooth

    var title: LocalizedStringResource {
        switch self {
        case .orders: "profile_orders"
        case .saved: "profile_saved"
        case .addresses: "profile_addresses"
        case .reviews: "profile_reviews"
        case .notifications: "profile_notifications"
        case .openBooth: "profile_open_booth"
        }
    }

    var symbolName: String {
        switch self {
        case .orders: "shippingbox"
        case .saved: "heart"
        case .addresses: "mappin.and.ellipse"
        case .reviews: "star"
        case .notifications: "bell"
        case .openBooth: "storefront"
        }
    }
}
