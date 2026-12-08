//
//  ComponentToken+ProgressBarExtension.swift
//  SparkComponentProgressBar
//
//  Created by Robin Lemaire on 07/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SparkTheming

public extension ComponentToken {

    /// The token values of the ProgressBar components derived from the theme.
    var progressBar: ProgressBarToken {
        return .init(theme: self.theme)
    }
}
