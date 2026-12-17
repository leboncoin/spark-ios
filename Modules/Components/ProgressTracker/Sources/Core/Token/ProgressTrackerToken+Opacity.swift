//
//  ProgressTrackerToken+Opacity.swift
//  SparkComponentProgressTracker
//
//  Created by Robin Lemaire on 17/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import Foundation
import SparkTheming

public extension ProgressTrackerToken {

    /// Contains the opacity token values of the ProgressTracker.
    struct Opacity: Equatable {

        // MARK: - Properties

        let theme: any Theme

        // MARK: - Methods

        /// The opacity of the indicator and the track.
        /// The upcoming and the disabled steps are dimmed.
        public func value(isDimmed: Bool) -> CGFloat {
            return isDimmed ? self.theme.dims.dim3 : self.theme.dims.none
        }

        // MARK: - Equatable

        public static func == (lhs: Opacity, rhs: Opacity) -> Bool {
            return lhs.theme.equals(rhs.theme)
        }
    }
}
