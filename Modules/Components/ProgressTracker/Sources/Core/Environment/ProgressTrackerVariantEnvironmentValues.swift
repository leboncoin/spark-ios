//
//  ProgressTrackerVariantEnvironmentValues.swift
//  SparkComponentProgressTracker
//
//  Created by Robin Lemaire on 17/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI

extension EnvironmentValues {
    @Entry var progressTrackerVariant: ProgressTrackerVariant = .tinted
}

public extension View {

    /// Set the **variant** on the ``SparkHProgressTracker`` and the ``SparkVProgressTracker``.
    ///
    /// The default value for this property is *ProgressTrackerVariant.tinted*.
    func sparkProgressTrackerVariant(_ variant: ProgressTrackerVariant) -> some View {
        self.environment(\.progressTrackerVariant, variant)
    }
}
