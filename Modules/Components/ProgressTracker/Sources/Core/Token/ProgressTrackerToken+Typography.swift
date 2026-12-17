//
//  ProgressTrackerToken+Typography.swift
//  SparkComponentProgressTracker
//
//  Created by Robin Lemaire on 17/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SparkTheming

public extension ProgressTrackerToken {

    /// Contains the typography token values of the ProgressTracker.
    struct Typography: Equatable {

        // MARK: - Properties

        let theme: any Theme

        /// The font of the indicator text.
        public var indicator: any TypographyFontToken {
            return self.theme.typography.body2Highlight
        }

        // MARK: - Methods

        /// The font of the label. The label of the current step is highlighted.
        public func label(isSelected: Bool) -> any TypographyFontToken {
            let typography = self.theme.typography

            return isSelected ? typography.body2Highlight : typography.body2
        }

        // MARK: - Equatable

        public static func == (lhs: Typography, rhs: Typography) -> Bool {
            return lhs.theme.equals(rhs.theme)
        }
    }
}
