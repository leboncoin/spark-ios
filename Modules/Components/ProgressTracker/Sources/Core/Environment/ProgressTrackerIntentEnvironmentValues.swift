//
//  ProgressTrackerIntentEnvironmentValues.swift
//  SparkComponentProgressTracker
//
//  Created by Robin Lemaire on 17/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI

extension EnvironmentValues {
    @Entry var progressTrackerIntent: ProgressTrackerIntent = .support
}

public extension View {

    /// Set the **intent** on the ``SparkHProgressTracker`` and the ``SparkVProgressTracker``.
    ///
    /// The default value for this property is *ProgressTrackerIntent.support*.
    func sparkProgressTrackerIntent(_ intent: ProgressTrackerIntent) -> some View {
        self.environment(\.progressTrackerIntent, intent)
    }
}
