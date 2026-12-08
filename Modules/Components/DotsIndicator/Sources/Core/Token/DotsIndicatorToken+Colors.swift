//
//  DotsIndicatorToken+Colors.swift
//  SparkComponentDotsIndicator
//
//  Created by Robin Lemaire on 24/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import Foundation
import SparkTheming

// MARK: - Colors

public extension DotsIndicatorToken {

    /// Contains the color token values of the DotsIndicator.
    struct Colors: Equatable {

        // MARK: - Properties

        let theme: any Theme

        // MARK: - Methods

        /// The color of a dot.
        ///
        /// - Parameters:
        ///   - intent: The intent of the dots indicator.
        ///   - isActive: Whether the dot is the active (current page) dot.
        public func dot(intent: DotsIndicatorIntent, isActive: Bool) -> any ColorToken {
            return self.dot(intent: intent, progress: isActive ? 1 : 0)
        }

        /// The color of a dot from its progress toward the active state.
        ///
        /// The opacity goes from the inactive dim (progress **0**) to the full color (progress **1**).
        /// Used when the dots follow a swipe (*position* initializers).
        ///
        /// - Parameters:
        ///   - intent: The intent of the dots indicator.
        ///   - progress: The progress of the dot toward the active state, clamped between **0** and **1**.
        public func dot(intent: DotsIndicatorIntent, progress: CGFloat) -> any ColorToken {
            let colors = self.theme.colors

            let color: any ColorToken = switch intent {
            case .support: colors.support.support
            case .surface: colors.base.surface
            }

            let progress = Swift.min(Swift.max(progress, 0), 1)
            guard progress < 1 else {
                return color
            }

            let dim = self.theme.dims.dim2
            return color.opacity(dim + (1 - dim) * progress)
        }

        /// The color of the background displayed during the long press.
        ///
        /// - Parameters:
        ///   - intent: The intent of the dots indicator.
        public func longPressBackground(intent: DotsIndicatorIntent) -> any ColorToken {
            return self.dot(intent: intent, isActive: true).opacity(self.theme.dims.dim4)
        }

        // MARK: - Equatable

        public static func == (lhs: Colors, rhs: Colors) -> Bool {
            return lhs.theme.equals(rhs.theme)
        }
    }
}
