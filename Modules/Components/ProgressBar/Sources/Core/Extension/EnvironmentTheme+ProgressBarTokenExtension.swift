//
//  EnvironmentTheme+ProgressBarTokenExtension.swift
//  SparkComponentProgressBar
//
//  Created by Robin Lemaire on 07/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SparkCommon

extension EnvironmentTheme {

    // MARK: - Private Properties

    private var token: ProgressBarToken {
        self.value.component.progressBar
    }

    // MARK: - Properties

    var border: ProgressBarToken.Border {
        self.token.border
    }

    var colors: ProgressBarToken.Colors {
        self.token.colors
    }

    var opacity: ProgressBarToken.Opacity {
        self.token.opacity
    }

    var size: ProgressBarToken.Size {
        self.token.size
    }

    var animation: ProgressBarToken.Animation {
        self.token.animation
    }
}
