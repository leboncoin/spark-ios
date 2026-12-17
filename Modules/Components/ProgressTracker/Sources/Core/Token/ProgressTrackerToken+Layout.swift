//
//  ProgressTrackerToken+Layout.swift
//  SparkComponentProgressTracker
//
//  Created by Robin Lemaire on 17/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import Foundation
import SparkTheming

public extension ProgressTrackerToken {

    /// Contains the layout token values of the ProgressTracker.
    struct Layout: Equatable {

        // MARK: - Properties

        let theme: any Theme

        /// The spacing between the indicator and the track.
        public var trackSpacing: CGFloat {
            return self.theme.layout.spacing.small
        }

        /// The spacing between the indicator and the label.
        public var labelSpacing: CGFloat {
            return self.theme.layout.spacing.medium
        }

        /// The minimum spacing between two labels (horizontal),
        /// or between the label and the next step (vertical).
        public var labelMinSpacing: CGFloat {
            return self.theme.layout.spacing.medium
        }

        // MARK: - Equatable

        public static func == (lhs: Layout, rhs: Layout) -> Bool {
            return lhs.theme.equals(rhs.theme)
        }
    }
}
