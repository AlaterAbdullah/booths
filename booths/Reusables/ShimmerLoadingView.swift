//
//  ShimmerLoadingView.swift
//  booths
//
//  Created by Abdullah Alater on 17/10/2026.
//
import SwiftUI

struct ShimmerLoadingView: View {
    @State private var move = false
    var body: some View {
        RoundedRectangle(cornerRadius: 5)
            .fill(Color(red: 0.11, green: 0.16, blue: 0.36))
            .frame(width: 100, height: 10)
            .overlay(
                LinearGradient(gradient: Gradient(colors: [.clear, Color(red: 0.97, green: 0.55, blue: 0.12), .clear]), startPoint: .leading, endPoint: .trailing)
                    .frame(width: 80)
                    .offset(x: move ? 50 : -50)
                    .animation(Animation.linear(duration: 1.5).repeatForever(), value: move)
            )
            .clipShape(RoundedRectangle(cornerRadius: 5))
            .onAppear { move.toggle() }
    }
}
