//
//  ReviewRow.swift
//  booths
//
//  Created by Abdullah Alater on 18/11/2026.
//

import SwiftUI

/// One review: the author's name, their stars, and their comment.
struct ReviewRow: View {
    let review: Review

    private let maximumStars = 5

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            HStack {
                Text(review.authorName)
                    .font(.subheadline.weight(.semibold))
                Spacer()
                stars
            }
            Text(review.comment)
                .font(.subheadline)
                .foregroundStyle(Color(.brandNavy).opacity(0.7))
        }
        .foregroundStyle(Color(.brandNavy))
        .padding(14)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(RoundedRectangle(cornerRadius: 14).fill(.white))
        .overlay(RoundedRectangle(cornerRadius: 14).stroke(Color(.brandNavy).opacity(0.08)))
        .accessibilityElement(children: .combine)
    }

    private var stars: some View {
        HStack(spacing: 2) {
            ForEach(1...maximumStars, id: \.self) { position in
                Image(systemName: position <= review.rating ? "star.fill" : "star")
            }
        }
        .font(.caption)
        .foregroundStyle(Color(.brandOrange))
        .accessibilityHidden(true)
    }
}

#Preview {
    ReviewRow(review: Review(id: "r1", boothID: "nour-knits", authorName: "Lina", rating: 4, comment: "Beautiful quality."))
        .padding()
}
