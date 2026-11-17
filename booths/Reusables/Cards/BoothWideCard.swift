//
//  BoothWideCard.swift
//  booths
//
//  Created by Abdullah Alater on 17/11/2026.
//

import SwiftUI

struct BoothWideCard: View {
    let booth: Booth

    private let width: CGFloat = 220
    private let coverHeight: CGFloat = 64
    private let logoDiameter: CGFloat = 46

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            cover
            BoothLogo(booth: booth, diameter: logoDiameter)
                .overlay(Circle().stroke(.white, lineWidth: 3))
                .padding(.leading, 12)
                .padding(.top, -logoDiameter / 2)
            VStack(alignment: .leading, spacing: 4) {
                Text(booth.name)
                    .font(.subheadline.weight(.semibold))
                    .foregroundStyle(Color(.brandNavy))
                    .lineLimit(1)
                ratingAndCity
            }
            .padding(.horizontal, 12)
            .padding(.top, 6)
            .padding(.bottom, 12)
        }
        .frame(width: width, alignment: .leading)
        .background(.white)
        .clipShape(RoundedRectangle(cornerRadius: 16))
        .overlay(RoundedRectangle(cornerRadius: 16).stroke(Color(.brandNavy).opacity(0.08)))
        .accessibilityElement(children: .combine)
    }

    private var cover: some View {
        Group {
            if let coverURL = booth.coverURL {
                AsyncImage(url: coverURL) { image in
                    image.resizable().scaledToFill()
                } placeholder: {
                    placeholderCover
                }
            } else {
                placeholderCover
            }
        }
        .frame(width: width, height: coverHeight)
        .clipped()
    }

    private var placeholderCover: some View {
        Color.placeholder(seed: booth.id).opacity(0.75)
    }

    private var ratingAndCity: some View {
        HStack(spacing: 6) {
            Label {
                Text(booth.rating, format: .number.precision(.fractionLength(1)))
            } icon: {
                Image(systemName: "star.fill")
                    .foregroundStyle(Color(.brandOrange))
            }
            if let city = booth.city {
                Text(verbatim: "·")
                Label(city, systemImage: "mappin.and.ellipse")
            }
        }
        .labelStyle(.titleAndIcon)
        .font(.caption)
        .foregroundStyle(Color(.brandNavy).opacity(0.6))
        .lineLimit(1)
    }
}

#Preview {
    BoothWideCard(booth: .preview)
        .padding()
}
