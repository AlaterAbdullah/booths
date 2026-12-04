//
//  Category.swift
//  booths
//
//  Created by Abdullah Alater on 14/11/2026.
//

import Foundation

struct Category: Identifiable, Decodable {
    let id: String
    let title: String
    let symbolName: String

    /// Maps the backend's JSON names to ours: "slug" → id, "name" → title, "icon" → symbolName.
    private enum CodingKeys: String, CodingKey {
        case id = "slug"
        case title = "name"
        case symbolName = "icon"
    }
}
