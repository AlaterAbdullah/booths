//
//  ProfileShortcutLabel.swift
//  booths
//
//  Created by Abdullah Alater on 18/11/2026.
//

import SwiftUI

/// A square tile with an orange icon and a short title, for the most-used profile screens.
struct ProfileShortcutLabel: View {
    let destination: ProfileDestination

    var body: some View {
        VStack(spacing: 6) {
            Image(systemName: destination.symbolName)
                .font(.title3)
                .foregroundStyle(Color(.brandOrange))
                // Same height for every icon, so all titles line up.
                .frame(height: 26)
            Text(destination.title)
                .font(.caption.weight(.medium))
                .foregroundStyle(Color(.brandNavy))
                .lineLimit(1)
                .minimumScaleFactor(0.8)
        }
        .frame(maxWidth: .infinity, minHeight: 72)
        .background(RoundedRectangle(cornerRadius: 14).fill(.white))
    }
}

#Preview {
    ProfileShortcutLabel(destination: .orders)
        .frame(width: 90)
        .padding()
        .background(Color(.background))
}
