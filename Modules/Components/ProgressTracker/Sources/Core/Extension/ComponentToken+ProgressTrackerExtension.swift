//
//  ComponentToken+ProgressTrackerExtension.swift
//  SparkComponentProgressTracker
//
//  Created by Robin Lemaire on 17/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SparkTheming

public extension ComponentToken {

    /// The token values of the ProgressTracker component derived from the theme.
    var progressTracker: ProgressTrackerToken {
        return .init(theme: self.theme)
    }
}
