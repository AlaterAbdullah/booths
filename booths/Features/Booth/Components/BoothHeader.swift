//
//  BoothHeader.swift
//  booths
//
//  Created by Abdullah Alater on 18/11/2026.
//

import SwiftUI

/// The top of a booth page: logo, name, rating with review count, and city.
struct BoothHeader: View {
    let booth: Booth
    let reviewCount: Int

    var body: some View {
        VStack(spacing: 8) {
            BoothLogo(booth: booth, diameter: 88)
            Text(booth.name)
                .font(.title2.weight(.bold))
                .foregroundStyle(Color(.brandNavy))
            HStack(spacing: 12) {
                Label {
                    Text("\(booth.rating, format: .number.precision(.fractionLength(1))) · \(Text("booth_review_count \(reviewCount)"))")
                } icon: {
                    Image(systemName: "star.fill")
                        .foregroundStyle(Color(.brandOrange))
                }
                if let city = booth.city {
                    Label(city, systemImage: "mappin.and.ellipse")
                }
            }
            .font(.subheadline)
            .foregroundStyle(Color(.brandNavy).opacity(0.6))
        }
        .frame(maxWidth: .infinity)
    }
}

#Preview {
    BoothHeader(booth: .preview, reviewCount: 3)
}
