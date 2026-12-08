//
//  ProgressBarToken+Size.swift
//  SparkComponentProgressBar
//
//  Created by Robin Lemaire on 07/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import Foundation

// MARK: - Size

public extension ProgressBarToken {

    /// Contains the theme-independent size values of the ProgressBar.
    struct Size: Equatable {

        // MARK: - Properties

        /// The height of the track and the indicator.
        public let height: CGFloat = 4

        /// The max width ratio of the indeterminate indicator is 0.5 (half the width of the track).
        public let indeterminateIndicatorMaxWidthRatio: CGFloat = 0.5
    }
}
