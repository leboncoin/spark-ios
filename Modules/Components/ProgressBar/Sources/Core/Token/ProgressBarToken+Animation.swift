//
//  ProgressBarToken+Animation.swift
//  SparkComponentProgressBar
//
//  Created by Robin Lemaire on 07/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import Foundation

// MARK: - Animation

public extension ProgressBarToken {

    /// Contains the theme-independent animation values of the indeterminate ProgressBar.
    struct Animation: Equatable {

        // MARK: - Properties

        /// The duration of each step of the indeterminate animation is 400ms.
        public let duration: TimeInterval = 0.4
    }
}
