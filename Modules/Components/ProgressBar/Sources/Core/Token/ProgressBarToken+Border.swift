//
//  ProgressBarToken+Border.swift
//  SparkComponentProgressBar
//
//  Created by Robin Lemaire on 07/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import Foundation
import SparkTheming

// MARK: - Border

public extension ProgressBarToken {

    /// Contains the border token values of the ProgressBar.
    struct Border: Equatable {

        // MARK: - Properties

        let theme: any Theme

        // MARK: - Methods

        /// The corner radius of the track and the indicator.
        public func radius(shape: ProgressBarShape) -> CGFloat {
            return switch shape {
            case .rounded: self.theme.border.radius.full
            case .square: .zero
            }
        }

        // MARK: - Equatable

        public static func == (lhs: Border, rhs: Border) -> Bool {
            return lhs.theme.equals(rhs.theme)
        }
    }
}
