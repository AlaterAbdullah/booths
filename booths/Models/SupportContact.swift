//
//  SupportContact.swift
//  booths
//
//  Created by Abdullah Alater on 18/11/2026.
//

import Foundation

/// How shoppers reach the Booths support team.
/// The values are placeholders: replace them with the real support number and email before release.
enum SupportContact {
    /// International format with no "+" or spaces, as WhatsApp links require.
    static let phoneNumber = "962790000000"
    static let email = "support@booths.app"

    static var whatsAppURL: URL? { URL(string: "https://wa.me/\(phoneNumber)") }
    static var phoneCallURL: URL? { URL(string: "tel://+\(phoneNumber)") }
    static var emailURL: URL? { URL(string: "mailto:\(email)") }
}
