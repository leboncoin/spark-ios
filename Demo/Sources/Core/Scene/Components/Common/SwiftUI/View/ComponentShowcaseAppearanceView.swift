//
//  ComponentShowcaseAppearanceView.swift
//  SparkDemo
//
//  Created by robin.lemaire on 18/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI

/// The component displayed in light, dark, high contrast light and high contrast dark.
struct ComponentShowcaseAppearanceView<Content: View>: View {

    // MARK: - Properties

    @ViewBuilder let content: () -> Content

    // MARK: - View

    var body: some View {
        ScrollView(.horizontal) {
            HStack(alignment: .bottom, spacing: .medium) {
                ForEach(ShowcaseAppearance.allCases, id: \.self) { appearance in
                    VStack(spacing: .small) {
                        AppearanceOverridesView(
                            isDark: appearance.isDark,
                            isHighContrast: appearance.isHighContrast,
                            content: self.content
                        )
                        .clipShape(RoundedRectangle(cornerRadius: Radius.medium.rawValue))

                        Text(appearance.name)
                            .font(.footnote)
                            .foregroundStyle(.secondary)
                    }
                }
            }
        }
        .scrollIndicators(.hidden)
    }
}

// MARK: - Appearance

private enum ShowcaseAppearance: CaseIterable {
    case light
    case dark
    case highContrastLight
    case highContrastDark

    // MARK: - Properties

    var name: String {
        return switch self {
        case .light: .showcaseAppearanceLight
        case .dark: .showcaseAppearanceDark
        case .highContrastLight: .showcaseAppearanceHighContrastLight
        case .highContrastDark: .showcaseAppearanceHighContrastDark
        }
    }

    var isDark: Bool {
        return switch self {
        case .light, .highContrastLight: false
        case .dark, .highContrastDark: true
        }
    }

    var isHighContrast: Bool {
        return switch self {
        case .light, .dark: false
        case .highContrastLight, .highContrastDark: true
        }
    }
}
