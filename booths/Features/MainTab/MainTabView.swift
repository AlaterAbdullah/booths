//
//  MainTabView.swift
//  booths
//
//  Created by Abdullah Alater on 14/11/2026.
//

import SwiftUI

/// The app's root after the splash screen: Apple's native tab bar,
/// which gets the Liquid Glass look automatically on iOS 26.
struct MainTabView: View {
    @State private var selectedTab: AppTab = .home

    var body: some View {
        TabView(selection: $selectedTab) {
            ForEach(AppTab.allCases) { tab in
                screen(for: tab)
                    .tabItem {
                        Label {
                            Text(tab.title)
                        } icon: {
                            Image(systemName: tab.symbolName)
                        }
                    }
                    .tag(tab)
            }
        }
        .tint(Color(.brandOrange))
    }

    @ViewBuilder
    private func screen(for tab: AppTab) -> some View {
        switch tab {
        case .home: HomeView()
        case .explore: ExploreView()
        case .following: FollowingView()
        case .cart: CartView()
        case .profile: ProfileView()
        }
    }
}

#Preview("English") {
    MainTabView()
}

#Preview("Arabic") {
    MainTabView()
        .environment(\.locale, Locale(identifier: "ar"))
        .environment(\.layoutDirection, .rightToLeft)
}
