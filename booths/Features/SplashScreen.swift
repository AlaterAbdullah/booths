//
//  SplashScreen.swift
//  booths
//
//  Created by Abdullah Alater on 17/10/2026.
//

import SwiftUI
import Foundation

struct SplashScreen: View {
    var body: some View {
        VStack {
            Image("booths_logo")
                .resizable()
                .scaledToFit()
                .frame(width: 230)
            
            ShimmerLoadingView()

            
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color(.background).ignoresSafeArea())
    }
    
}

