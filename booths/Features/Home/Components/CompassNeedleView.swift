//
//  CompassNeedleView.swift
//  booths
//
//  Created by Abdullah Alater on 14/11/2026.
//

import SwiftUI

/// An arrow that starts at the compass center and points straight up.
/// Its frame is twice the needle length, so rotating it pivots around the compass center.
struct CompassNeedleView: View {
    let length: CGFloat
    var tipSize: CGFloat = 16
    var shaftWidth: CGFloat = 5

    var body: some View {
        VStack(spacing: 0) {
            NeedleTipShape()
                .fill(Color(.brandOrange))
                .frame(width: tipSize, height: tipSize)
            Capsule()
                .fill(Color(.brandOrange))
                .frame(width: shaftWidth, height: length - tipSize)
            Spacer(minLength: length)
        }
        .frame(height: length * 2)
        .accessibilityHidden(true)
    }
}

/// An upward-pointing triangle used as the needle's arrowhead.
private struct NeedleTipShape: Shape {
    func path(in rect: CGRect) -> Path {
        Path { path in
            path.move(to: CGPoint(x: rect.midX, y: rect.minY))
            path.addLine(to: CGPoint(x: rect.maxX, y: rect.maxY))
            path.addLine(to: CGPoint(x: rect.minX, y: rect.maxY))
            path.closeSubpath()
        }
    }
}

#Preview {
    CompassNeedleView(length: 50)
}
