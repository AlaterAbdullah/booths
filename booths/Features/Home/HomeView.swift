//
//  HomeView.swift
//  booths
//
//  Created by Abdullah Alater on 17/10/2026.
//
import SwiftUI

struct HomeView: View {
    @State private var viewModel = HomeViewModel()

    var body: some View {
        VStack(spacing: 0) {
            header
            Spacer()
            Text("home_compass_hint")
                .font(.subheadline)
                .foregroundStyle(Color(.brandNavy).opacity(0.6))
                .padding(.bottom, 24)
            CategoryCompassView(viewModel: viewModel)
            Spacer()
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color(.background).ignoresSafeArea())
    }

    private var header: some View {
        Image("booths_logo")
            .resizable()
            .scaledToFit()
            .frame(height: 90)
            .accessibilityLabel(Text("home_screen"))
    }
}

#Preview("English") {
    HomeView()
}

#Preview("Arabic") {
    HomeView()
        .environment(\.locale, Locale(identifier: "ar"))
        .environment(\.layoutDirection, .rightToLeft)
}
