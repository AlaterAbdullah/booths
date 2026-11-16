//
//  BoothCard.swift
//  booths
//
//  Created by Abdullah Alater on 14/11/2026.
//

import SwiftUI

/// A small card showing a booth's logo, name, and rating.
struct BoothCard: View {
    let booth: Booth

    var body: some View {
        VStack(spacing: 8) {
            BoothLogo(booth: booth, diameter: 56)
            Text(booth.name)
                .font(.subheadline.weight(.semibold))
                .foregroundStyle(Color(.brandNavy))
                .lineLimit(1)
            Label {
                Text(booth.rating, format: .number.precision(.fractionLength(1)))
            } icon: {
                Image(systemName: "star.fill")
                    .foregroundStyle(Color(.brandOrange))
            }
            .font(.caption)
            .foregroundStyle(Color(.brandNavy).opacity(0.6))
        }
        .padding(.vertical, 14)
        .padding(.horizontal, 8)
        .frame(width: 116)
        .background(RoundedRectangle(cornerRadius: 16).fill(.white))
        .overlay(RoundedRectangle(cornerRadius: 16).stroke(Color(.brandNavy).opacity(0.08)))
        .accessibilityElement(children: .combine)
    }
}

#Preview {
    BoothCard(booth: .preview)
}
