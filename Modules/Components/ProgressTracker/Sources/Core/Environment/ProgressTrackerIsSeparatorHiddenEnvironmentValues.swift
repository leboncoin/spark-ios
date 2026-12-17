//
//  ProgressTrackerIsSeparatorHiddenEnvironmentValues.swift
//  SparkComponentProgressTracker
//
//  Created by Robin Lemaire on 17/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI

extension EnvironmentValues {
    @Entry var progressTrackerIsSeparatorHidden: Bool = false
}

public extension View {

    /// Hide or show the **separator** (the track between the indicators)
    /// on the ``SparkHProgressTracker`` and the ``SparkVProgressTracker``.
    ///
    /// The default value for this property is *false*.
    func sparkProgressTrackerIsSeparatorHidden(_ isHidden: Bool) -> some View {
        self.environment(\.progressTrackerIsSeparatorHidden, isHidden)
    }
}
