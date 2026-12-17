//
//  ProgressTrackerToken+Border.swift
//  SparkComponentProgressTracker
//
//  Created by Robin Lemaire on 17/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import Foundation
import SparkTheming

public extension ProgressTrackerToken {

    /// Contains the border token values of the ProgressTracker.
    struct Border: Equatable {

        // MARK: - Properties

        let theme: any Theme

        /// The border width of the indicator.
        public var width: CGFloat {
            return self.theme.border.width.small
        }

        /// The border radius of the indicator.
        public var radius: CGFloat {
            return self.theme.border.radius.full
        }

        // MARK: - Equatable

        public static func == (lhs: Border, rhs: Border) -> Bool {
            return lhs.theme.equals(rhs.theme)
        }
    }
}
