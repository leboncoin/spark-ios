//
//  EnvironmentTheme+ProgressTrackerTokenExtension.swift
//  SparkComponentProgressTracker
//
//  Created by Robin Lemaire on 17/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SparkCommon

extension EnvironmentTheme {

    // MARK: - Private Properties

    private var token: ProgressTrackerToken {
        self.value.component.progressTracker
    }

    // MARK: - Properties

    var border: ProgressTrackerToken.Border {
        self.token.border
    }

    var colors: ProgressTrackerToken.Colors {
        self.token.colors
    }

    var layout: ProgressTrackerToken.Layout {
        self.token.layout
    }

    var opacity: ProgressTrackerToken.Opacity {
        self.token.opacity
    }

    var typography: ProgressTrackerToken.Typography {
        self.token.typography
    }

    var size: ProgressTrackerToken.Size {
        self.token.size
    }
}
