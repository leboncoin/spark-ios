//
//  ProgressTrackerIndicatorSizeEnvironmentValues.swift
//  SparkComponentProgressTracker
//
//  Created by Robin Lemaire on 17/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI

extension EnvironmentValues {
    @Entry var progressTrackerIndicatorSize: ProgressTrackerIndicatorSize = .default
}

public extension View {

    /// Set the **indicator size** on the ``SparkVProgressTracker``.
    ///
    /// - Note: The ``SparkHProgressTracker`` is interactive, so it always uses the **large** size.
    ///
    /// The default value for this property is *ProgressTrackerIndicatorSize.large*.
    func sparkProgressTrackerIndicatorSize(_ size: ProgressTrackerIndicatorSize) -> some View {
        self.environment(\.progressTrackerIndicatorSize, size)
    }
}
