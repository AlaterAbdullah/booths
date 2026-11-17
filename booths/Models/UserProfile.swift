//
//  UserProfile.swift
//  booths
//
//  Created by Abdullah Alater on 18/11/2026.
//

import Foundation

/// The signed-in shopper.
struct UserProfile {
    let name: String
    let phoneNumber: String
}

extension UserProfile {
    /// Placeholder user until sign-in exists.
    static let sample = UserProfile(name: "Abdullah", phoneNumber: "+962 7X XXX XXXX")
}
