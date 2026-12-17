//
//  ProgressTrackerIndicatorSize.swift
//  SparkComponentProgressTracker
//
//  Created by Robin Lemaire on 17/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import Foundation

/// The size of the indicators of the ``SparkVProgressTracker``.
///
/// - Note: The ``SparkHProgressTracker`` is interactive, so it always uses the **large** size.
///
/// The default value is **large**.
public enum ProgressTrackerIndicatorSize: Hashable, Sendable {
    /// The small indicator (16pt). The content of the indicator is never displayed.
    case small
    /// The medium indicator (24pt).
    case medium
    /// The large indicator (32pt).
    case large
    /// A custom indicator size.
    /// The content of the indicator is displayed only if the value is equal or greater than the **medium** size.
    case custom(CGFloat)

    // MARK: - Properties

    /// The default case. Equals to **.large**.
    public static let `default`: Self = .large
}
