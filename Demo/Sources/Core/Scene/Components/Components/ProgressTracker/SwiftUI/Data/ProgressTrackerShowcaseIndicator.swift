//
//  ProgressTrackerShowcaseIndicator.swift
//  SparkDemo
//
//  Created by robin.lemaire on 17/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI
@_spi(SI_SPI) import SparkComponentProgressTracker

/// The indicator displayed by the demo items.
enum ProgressTrackerShowcaseIndicator: String, CaseIterable {
    case automatic
    case empty
    case icon
    case text
    case custom

    // MARK: - Methods

    /// The indicator content of the specification (*nil* for the custom view).
    func content(index: Int) -> ProgressTrackerIndicatorContent? {
        return switch self {
        case .automatic: .automatic
        case .empty: .empty
        case .icon: .icon(Image(icon: .starFill))
        case .text: .text(Self.text(index: index))
        case .custom: nil
        }
    }

    /// The text displayed by the *text* indicator.
    static func text(index: Int) -> String {
        "A\(index + 1)"
    }
}
