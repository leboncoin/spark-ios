//
//  DotsIndicatorToken+Size.swift
//  SparkComponentDotsIndicator
//
//  Created by Robin Lemaire on 24/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import Foundation

// MARK: - Size

public extension DotsIndicatorToken {

    /// Contains the theme-independent size values of the DotsIndicator.
    struct Size: Equatable {

        // MARK: - Properties

        /// The ratio between the width of the active dot and its height.
        public let activeDotWidthRatio: CGFloat = 4

        // MARK: - Methods

        /// The height of the dots (active and inactive).
        public func dotHeight(size: DotsIndicatorSize) -> CGFloat {
            return switch size {
            case .small: 4
            case .medium: 8
            case .large: 16
            }
        }

        /// The width of a dot.
        ///
        /// The inactive dot is a circle, the active dot width is its height multiplied by ``activeDotWidthRatio``.
        public func dotWidth(size: DotsIndicatorSize, isActive: Bool) -> CGFloat {
            return self.dotWidth(size: size, progress: isActive ? 1 : 0)
        }

        /// The width of a dot from its progress toward the active state.
        ///
        /// The width goes from the inactive width (progress **0**) to the active width (progress **1**).
        /// Used when the dots follow a swipe (*position* initializers).
        ///
        /// - Parameters:
        ///   - size: The size of the dots indicator.
        ///   - progress: The progress of the dot toward the active state, clamped between **0** and **1**.
        public func dotWidth(size: DotsIndicatorSize, progress: CGFloat) -> CGFloat {
            let height = self.dotHeight(size: size)
            let progress = Swift.min(Swift.max(progress, 0), 1)

            return height + (height * self.activeDotWidthRatio - height) * progress
        }
    }
}
