//
//  boothsApp.swift
//  booths
//
//  Created by Abdullah Alater on 17/10/2026.
//

import SwiftUI

@main
struct boothsApp: App {
    @State private var showSplash = true
    
    var body: some Scene {
        WindowGroup {
            ZStack {
                if showSplash {
                    SplashScreen()
                } else {
                    MainTabView()
                }
            }
            
            .task {
                try? await Task.sleep(for: .seconds(4))
                withAnimation { showSplash = false }
            }
        }
    }
}
