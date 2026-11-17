//
//  BoothTabBar.swift
//  booths
//
//  Created by Abdullah Alater on 18/11/2026.
//

import SwiftUI

/// Products / About / Reviews, with an orange underline that slides to the selected tab.
struct BoothTabBar: View {
    @Binding var selection: BoothTab
    @Namespace private var underlineNamespace

    var body: some View {
        HStack(spacing: 0) {
            ForEach(BoothTab.allCases) { tab in
                tabButton(tab)
            }
        }
        .overlay(alignment: .bottom) {
            Rectangle()
                .fill(Color(.brandNavy).opacity(0.08))
                .frame(height: 1)
        }
    }

    private func tabButton(_ tab: BoothTab) -> some View {
        let isSelected = selection == tab
        return Button {
            withAnimation(.snappy) { selection = tab }
        } label: {
            VStack(spacing: 10) {
                Text(tab.title)
                    .font(.subheadline.weight(isSelected ? .semibold : .regular))
                    .foregroundStyle(Color(.brandNavy).opacity(isSelected ? 1 : 0.5))
                underline(isVisible: isSelected)
            }
            .frame(maxWidth: .infinity)
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .accessibilityAddTraits(isSelected ? .isSelected : [])
    }

    @ViewBuilder
    private func underline(isVisible: Bool) -> some View {
        if isVisible {
            Capsule()
                .fill(Color(.brandOrange))
                .frame(height: 2)
                .matchedGeometryEffect(id: "underline", in: underlineNamespace)
        } else {
            Color.clear.frame(height: 2)
        }
    }
}

#Preview {
    @Previewable @State var selection = BoothTab.products
    BoothTabBar(selection: $selection)
}
