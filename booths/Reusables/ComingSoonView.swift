//
//  ComingSoonView.swift
//  booths
//
//  Created by Abdullah Alater on 14/11/2026.
//

import SwiftUI

/// Temporary content for a screen that hasn't been built yet.
struct ComingSoonView: View {
    let title: LocalizedStringResource
    let symbolName: String

    var body: some View {
        ContentUnavailableView {
            Label {
                Text(title)
            } icon: {
                Image(systemName: symbolName)
                    .foregroundStyle(Color(.brandOrange))
            }
        } description: {
            Text("coming_soon_description")
        }
        .foregroundStyle(Color(.brandNavy))
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color(.background).ignoresSafeArea())
    }
}

#Preview {
    ComingSoonView(title: "tab_explore", symbolName: "flame")
}
