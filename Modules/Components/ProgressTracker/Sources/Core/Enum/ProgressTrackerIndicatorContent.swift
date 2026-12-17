//
//  ProgressTrackerIndicatorContent.swift
//  SparkComponentProgressTracker
//
//  Created by Robin Lemaire on 17/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI

/// The content displayed inside the indicator of a ``SparkProgressTrackerItem``.
///
/// The default value is **automatic**.
public enum ProgressTrackerIndicatorContent {
    /// The content depends on the status of the step:
    /// - a **check** icon for the completed steps,
    /// - the **number** of the step for the current and the upcoming steps.
    case automatic
    /// No content.
    case empty
    /// An icon.
    case icon(Image)
    /// A text. **Two characters maximum** are recommended.
    case text(String)

    // MARK: - Properties

    /// The default case. Equals to **.automatic**.
    public static let `default`: Self = .automatic
}
