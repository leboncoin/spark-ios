//
//  ProgressBarToken+Opacity.swift
//  SparkComponentProgressBar
//
//  Created by Robin Lemaire on 07/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import Foundation

// MARK: - Opacity

public extension ProgressBarToken {

    /// Contains the theme-independent opacity values of the ProgressBar.
    struct Opacity: Equatable {

        // MARK: - Methods

        /// The opacity of the indeterminate indicator.
        /// The indicator is only visible when the progress bar is animated.
        public func indeterminateIndicator(isAnimated: Bool) -> CGFloat {
            return isAnimated ? 1 : 0
        }
    }
}
