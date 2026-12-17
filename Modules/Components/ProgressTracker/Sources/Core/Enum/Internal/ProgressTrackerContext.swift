//
//  ProgressTrackerContext.swift
//  SparkComponentProgressTracker
//
//  Created by Robin Lemaire on 17/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import Foundation

/// The context used by the ``SparkProgressTrackerItem`` to know what it must render.
enum ProgressTrackerContext {
    /// Used only to collect the items (tag and state) on the progress tracker.
    case collecting
    /// Render the indicator of the item.
    case indicator
    /// Render the label of the item.
    case label
}
