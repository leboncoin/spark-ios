//
//  ProgressBarToken+Colors.swift
//  SparkComponentProgressBar
//
//  Created by Robin Lemaire on 07/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SparkTheming

// MARK: - Colors

public extension ProgressBarToken {

    /// Contains the color token values of the ProgressBar.
    struct Colors: Equatable {

        // MARK: - Properties

        let theme: any Theme

        /// The background color of the track.
        public var track: any ColorToken {
            return self.theme.colors.base.onBackground.opacity(self.theme.dims.dim4)
        }

        // MARK: - Methods

        /// The background color of the indicator.
        public func indicator(intent: ProgressBarIntent) -> any ColorToken {
            let colors = self.theme.colors

            return switch intent {
            case .accent: colors.accent.accent
            case .alert: colors.feedback.alert
            case .danger: colors.feedback.error
            case .info: colors.feedback.info
            case .main: colors.main.main
            case .neutral: colors.feedback.neutral
            case .success: colors.feedback.success
            case .support: colors.support.support
            }
        }

        // MARK: - Equatable

        public static func == (lhs: Colors, rhs: Colors) -> Bool {
            return lhs.theme.equals(rhs.theme)
        }
    }
}
