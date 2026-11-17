//
//  ProfileView.swift
//  booths
//
//  Created by Abdullah Alater on 14/11/2026.
//

import SwiftUI

/// The Profile tab: a greeting, shortcuts to the most-used screens, settings and support, "Open your booth", and log out.
struct ProfileView: View {
    var user: UserProfile = .sample

    @Environment(\.openURL) private var openURL

    @State private var isShowingSupportOptions = false
    @State private var isConfirmingLogOut = false

    private let shortcuts: [ProfileDestination] = [.orders, .saved, .addresses, .reviews]

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 20) {
                    ProfileHeader(user: user)
                    shortcutTiles
                    settingsSection
                    openBoothSection
                    logOutSection
                }
                .padding(16)
            }
            .background(Color(.background).ignoresSafeArea())
            .navigationDestination(for: ProfileDestination.self) { destination in
                ComingSoonView(title: destination.title, symbolName: destination.symbolName)
            }
        }
    }

    private var shortcutTiles: some View {
        HStack(spacing: 10) {
            ForEach(shortcuts, id: \.self) { destination in
                NavigationLink(value: destination) {
                    ProfileShortcutLabel(destination: destination)
                }
                .buttonStyle(.plain)
            }
        }
    }

    private var settingsSection: some View {
        section {
            Button(action: openAppSettings) {
                ProfileRowLabel(
                    title: "profile_language",
                    symbolName: "globe",
                    iconColor: Color(hex: "534AB7"),
                    value: currentLanguageName
                )
            }
            .buttonStyle(.plain)
            rowDivider
            destinationRow(.notifications, iconColor: Color(.brandOrange))
            rowDivider
            Button { isShowingSupportOptions = true } label: {
                ProfileRowLabel(title: "profile_contact_support", symbolName: "headphones", iconColor: Color(hex: "0F6E56"))
            }
            .buttonStyle(.plain)
        }
        .confirmationDialog("profile_contact_support", isPresented: $isShowingSupportOptions, titleVisibility: .visible) {
            Button("support_whatsapp") { open(SupportContact.whatsAppURL) }
            Button("support_call") { open(SupportContact.phoneCallURL) }
            Button("support_email") { open(SupportContact.emailURL) }
        }
    }

    private var openBoothSection: some View {
        section {
            destinationRow(.openBooth, iconColor: Color(.brandNavy))
        }
    }

    private var logOutSection: some View {
        Button(role: .destructive) { isConfirmingLogOut = true } label: {
            Label("profile_log_out", systemImage: "rectangle.portrait.and.arrow.right")
                .font(.body.weight(.medium))
                .foregroundStyle(.red)
                .frame(maxWidth: .infinity, minHeight: 52)
                .background(RoundedRectangle(cornerRadius: 16).fill(.white))
        }
        .buttonStyle(.plain)
        .confirmationDialog("profile_log_out_question", isPresented: $isConfirmingLogOut, titleVisibility: .visible) {
            Button("profile_log_out", role: .destructive, action: logOut)
        }
    }

    private func destinationRow(_ destination: ProfileDestination, iconColor: Color) -> some View {
        NavigationLink(value: destination) {
            ProfileRowLabel(title: destination.title, symbolName: destination.symbolName, iconColor: iconColor)
        }
        .buttonStyle(.plain)
    }

    /// A white rounded card that groups rows, like the grouped lists in iOS Settings.
    private func section<Content: View>(@ViewBuilder content: () -> Content) -> some View {
        VStack(spacing: 0, content: content)
            .background(RoundedRectangle(cornerRadius: 16).fill(.white))
    }

    /// A hairline between rows, starting after the icon so the icons line up cleanly.
    private var rowDivider: some View {
        Divider().padding(.leading, 56)
    }

    /// The app's current language, written in that language ("English" or "العربية").
    private var currentLanguageName: String? {
        guard let languageCode = Locale.current.language.languageCode?.identifier else { return nil }
        return Locale.current.localizedString(forLanguageCode: languageCode)
    }

    /// Opens this app's page in iOS Settings, where the shopper picks the app's language.
    private func openAppSettings() {
        open(URL(string: UIApplication.openSettingsURLString))
    }

    private func open(_ url: URL?) {
        guard let url else { return }
        openURL(url)
    }

    private func logOut() {
        // Sign-in arrives with the backend. Then this clears the saved tokens and shows the guest profile.
    }
}

#Preview("English") {
    ProfileView()
}

#Preview("Arabic") {
    ProfileView()
        .environment(\.locale, Locale(identifier: "ar"))
        .environment(\.layoutDirection, .rightToLeft)
}
