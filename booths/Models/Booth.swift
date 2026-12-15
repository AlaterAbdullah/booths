//
//  Booth.swift
//  booths
//
//  Created by Abdullah Alater on 14/11/2026.
//

import Foundation

struct Booth: Identifiable, Hashable, Decodable {
    let id: String
    let name: String
    let rating: Double
    var ratingCount: Int = 0
    var city: String? = nil
    var story: String? = nil
    var isHomeBusiness: Bool = false
    var logoURL: URL? = nil
    var coverURL: URL? = nil

    private enum CodingKeys: String, CodingKey {
        case id, name, city, isHomeBusiness, ratingCount
        case rating = "ratingAverage"
        case logoURL = "logoUrl"
    }
}
