//
//  ColorAppearance.swift
//  SparkDemo
//
//  Created by robin.lemaire on 16/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI

/// The appearances used to resolve a dynamic color.
enum ColorAppearance: String, CaseIterable, Identifiable {
    case light
    case dark
    case lightHighContrast
    case darkHighContrast

    // MARK: - Properties

    var id: String {
        self.rawValue
    }

    var title: String {
        return switch self {
        case .light: .colorAppearanceLight
        case .dark: .colorAppearanceDark
        case .lightHighContrast: .colorAppearanceLightHighContrast
        case .darkHighContrast: .colorAppearanceDarkHighContrast
        }
    }

    var icon: String {
        return switch self {
        case .light: "sun.max"
        case .dark: "moon"
        case .lightHighContrast: "sun.max.circle.fill"
        case .darkHighContrast: "moon.circle.fill"
        }
    }

    // MARK: - Methods

    /// The color resolved for this appearance.
    func resolve(_ color: Color) -> Color {
        #if os(iOS)
        return Color(uiColor: self.platformColor(color))
        #else
        return Color(nsColor: self.platformColor(color))
        #endif
    }

    /// The hexadecimal value (#RRGGBB, with the alpha in % if not opaque) of the color resolved for this appearance.
    func hex(of color: Color) -> String {
        var red: CGFloat = 0, green: CGFloat = 0, blue: CGFloat = 0, alpha: CGFloat = 0
        #if os(iOS)
        self.platformColor(color).getRed(&red, green: &green, blue: &blue, alpha: &alpha)
        #else
        let nsColor = self.platformColor(color).usingColorSpace(.sRGB) ?? self.platformColor(color)
        nsColor.getRed(&red, green: &green, blue: &blue, alpha: &alpha)
        #endif

        let component: (CGFloat) -> Int = { Int((min(max($0, 0), 1) * 255).rounded()) }
        let hex = String(format: "#%02X%02X%02X", component(red), component(green), component(blue))
        return alpha < 1 ? "\(hex) · \(Int((alpha * 100).rounded()))%" : hex
    }

    // MARK: - Private Methods

    #if os(iOS)
    private func platformColor(_ color: Color) -> UIColor {
        let traits = UITraitCollection { mutableTraits in
            mutableTraits.userInterfaceStyle = self.isDark ? .dark : .light
            mutableTraits.accessibilityContrast = self.isHighContrast ? .high : .normal
        }
        return UIColor(color).resolvedColor(with: traits)
    }
    #else
    private func platformColor(_ color: Color) -> NSColor {
        let appearanceName: NSAppearance.Name = switch self {
        case .light: .aqua
        case .dark: .darkAqua
        case .lightHighContrast: .accessibilityHighContrastAqua
        case .darkHighContrast: .accessibilityHighContrastDarkAqua
        }

        guard let appearance = NSAppearance(named: appearanceName) else {
            return NSColor(color)
        }

        var resolvedColor = NSColor(color)
        appearance.performAsCurrentDrawingAppearance {
            resolvedColor = NSColor(color).usingColorSpace(.sRGB) ?? NSColor(color)
        }
        return resolvedColor
    }
    #endif

    // MARK: - Getter

    private var isDark: Bool {
        return switch self {
        case .light, .lightHighContrast: false
        case .dark, .darkHighContrast: true
        }
    }

    private var isHighContrast: Bool {
        return switch self {
        case .light, .dark: false
        case .lightHighContrast, .darkHighContrast: true
        }
    }
}
