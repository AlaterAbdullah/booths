//
//  BoothViewModel.swift
//  booths
//
//  Created by Abdullah Alater on 18/11/2026.
//

import Foundation

@Observable
final class BoothViewModel {
    let booth: Booth
    // Empty until the backend serves a booth's products and reviews.
    let products: [Product] = []
    let reviews: [Review] = []

    init(booth: Booth) {
        self.booth = booth
    }
}
