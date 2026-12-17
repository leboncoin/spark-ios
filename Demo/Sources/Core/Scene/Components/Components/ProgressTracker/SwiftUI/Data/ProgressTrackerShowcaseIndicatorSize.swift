//
//  ProgressTrackerShowcaseIndicatorSize.swift
//  SparkDemo
//
//  Created by robin.lemaire on 17/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import Foundation
@_spi(SI_SPI) import SparkComponentProgressTracker

/// The indicator size of the vertical progress tracker.
enum ProgressTrackerShowcaseIndicatorSize: String, CaseIterable {
    case small
    case medium
    case large
    case custom

    // MARK: - Properties

    /// The size of the custom case.
    static let customValue: CGFloat = 40

    /// The component value.
    var value: ProgressTrackerIndicatorSize {
        return switch self {
        case .small: .small
        case .medium: .medium
        case .large: .large
        case .custom: .custom(Self.customValue)
        }
    }

    /// The code of the component value.
    var code: String {
        return switch self {
        case .custom: ".custom(\(Int(Self.customValue)))"
        default: ".\(self.rawValue)"
        }
    }
}
