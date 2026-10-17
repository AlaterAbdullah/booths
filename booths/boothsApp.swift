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
                        .transition(.opacity)
                } else {
                    SplashScreen()
                }
            }
            
            .task {
                try? await Task.sleep(for: .seconds(1.5))
                withAnimation { showSplash = false }
            }
        }
    }
}
