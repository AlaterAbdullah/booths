//
//  SupportContact.swift
//  booths
//
//  Created by Abdullah Alater on 18/11/2026.
//

import Foundation

enum SupportContact {
    /// Digits only, no "+" or spaces: WhatsApp and phone links need that.
    static let phoneNumber = "962776485345"
    static let email = "support@booths.app"

    static var whatsAppURL: URL? { URL(string: "https://wa.me/\(phoneNumber)") }
    static var phoneCallURL: URL? { URL(string: "tel://+\(phoneNumber)") }
    static var emailURL: URL? { URL(string: "mailto:\(email)") }
}
