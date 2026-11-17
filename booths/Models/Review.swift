//
//  Review.swift
//  booths
//
//  Created by Abdullah Alater on 18/11/2026.
//

import Foundation

/// A shopper's rating and comment about a booth.
struct Review: Identifiable {
    let id: String
    let boothID: Booth.ID
    let authorName: String
    /// Whole stars, 1 to 5.
    let rating: Int
    let comment: String
}
