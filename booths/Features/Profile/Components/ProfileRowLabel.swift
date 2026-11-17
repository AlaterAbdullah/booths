//
//  ProfileRowLabel.swift
//  booths
//
//  Created by Abdullah Alater on 18/11/2026.
//

import SwiftUI

/// One row of a profile list: a colored icon, a title, an optional value on the trailing side, and a chevron.
struct ProfileRowLabel: View {
    let title: LocalizedStringResource
    let symbolName: String
    let iconColor: Color
    var value: String? = nil

    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: symbolName)
                .font(.subheadline.weight(.semibold))
                .foregroundStyle(.white)
                .frame(width: 30, height: 30)
                .background(RoundedRectangle(cornerRadius: 8).fill(iconColor))
            Text(title)
                .foregroundStyle(Color(.brandNavy))
            Spacer()
            if let value {
                Text(verbatim: value)
                    .foregroundStyle(Color(.brandNavy).opacity(0.5))
            }
            Image(systemName: "chevron.forward")
                .font(.footnote.weight(.semibold))
                .foregroundStyle(Color(.brandNavy).opacity(0.3))
        }
        .font(.body)
        .padding(.horizontal, 14)
        .padding(.vertical, 12)
        .contentShape(Rectangle())
    }
}

#Preview {
    ProfileRowLabel(title: "profile_language", symbolName: "globe", iconColor: .purple, value: "English")
        .background(.white)
}
