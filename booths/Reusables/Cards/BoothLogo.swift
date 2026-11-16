//
//  BoothLogo.swift
//  booths
//
//  Created by Abdullah Alater on 14/11/2026.
//

import SwiftUI

/// A booth's round logo, or its first letter on a colored circle when it has no logo yet.
struct BoothLogo: View {
    let booth: Booth
    let diameter: CGFloat

    var body: some View {
        Group {
            if let logoURL = booth.logoURL {
                AsyncImage(url: logoURL) { image in
                    image.resizable().scaledToFill()
                } placeholder: {
                    initialLetterLogo
                }
            } else {
                initialLetterLogo
            }
        }
        .frame(width: diameter, height: diameter)
        .clipShape(Circle())
        .accessibilityHidden(true)
    }

    private var initialLetterLogo: some View {
        Text(booth.name.prefix(1))
            .font(.system(size: diameter * 0.42, weight: .bold))
            .foregroundStyle(.white)
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(Color.placeholder(seed: booth.id))
    }
}

#Preview {
    BoothLogo(booth: Booth(id: "clothe8989s", name: "H&M", categoryID: "clothes", rating: 3.5), diameter: 56)
        
}
