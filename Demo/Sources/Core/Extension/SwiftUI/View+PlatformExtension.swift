//
//  View+PlatformExtension.swift
//  SparkDemo
//
//  Created by robin.lemaire on 10/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI

// MARK: - Color

extension Color {

    // MARK: - Properties

    /// The grouped background color (iOS) or the window background color (macOS).
    static var demoGroupedBackground: Color {
        #if os(iOS)
        Color(uiColor: .systemGroupedBackground)
        #else
        Color(nsColor: .windowBackgroundColor)
        #endif
    }

    /// The secondary grouped background color (iOS) or the control background color (macOS).
    static var demoSecondaryGroupedBackground: Color {
        #if os(iOS)
        Color(uiColor: .secondarySystemGroupedBackground)
        #else
        Color(nsColor: .controlBackgroundColor)
        #endif
    }
}

// MARK: - Pasteboard

enum DemoPasteboard {

    // MARK: - Methods

    /// Copy the string in the general pasteboard.
    static func copy(_ string: String) {
        #if os(iOS)
        UIPasteboard.general.string = string
        #else
        NSPasteboard.general.clearContents()
        NSPasteboard.general.setString(string, forType: .string)
        #endif
    }
}

// MARK: - Toolbar

extension ToolbarItemPlacement {

    // MARK: - Properties

    /// The trailing placement of the navigation bar (iOS) or the primary action (macOS).
    static var demoTrailing: Self {
        #if os(iOS)
        .topBarTrailing
        #else
        .primaryAction
        #endif
    }
}

// MARK: - View

extension View {

    // MARK: - Methods

    /// Display the navigation title inline. Does nothing on macOS.
    func demoInlineNavigationTitle() -> some View {
        #if os(iOS)
        self.navigationBarTitleDisplayMode(.inline)
        #else
        self
        #endif
    }

    /// Apply the inset grouped list style (iOS) or the inset list style (macOS).
    @ViewBuilder
    func demoInsetGroupedListStyle() -> some View {
        #if os(iOS)
        self.listStyle(.insetGrouped)
        #else
        self.listStyle(.inset)
        #endif
    }
}
