//
//  ProfileHeader.swift
//  booths
//
//  Created by Abdullah Alater on 18/11/2026.
//

import SwiftUI

/// The top of the profile: the user's initial in a circle, a greeting, and their phone number.
struct ProfileHeader: View {
    let user: UserProfile

    private let avatarDiameter: CGFloat = 52

    var body: some View {
        HStack(spacing: 12) {
            Text(user.name.prefix(1))
                .font(.title3.weight(.bold))
                .foregroundStyle(.white)
                .frame(width: avatarDiameter, height: avatarDiameter)
                .background(Circle().fill(Color(.brandNavy)))
                .accessibilityHidden(true)
            VStack(alignment: .leading, spacing: 2) {
                Text("profile_greeting \(user.name)")
                    .font(.title3.weight(.bold))
                    .foregroundStyle(Color(.brandNavy))
                Text(verbatim: user.phoneNumber)
                    .font(.subheadline)
                    .foregroundStyle(Color(.brandNavy).opacity(0.6))
            }
            Spacer()
        }
        .accessibilityElement(children: .combine)
    }
}

#Preview {
    ProfileHeader(user: .sample)
        .padding()
}
