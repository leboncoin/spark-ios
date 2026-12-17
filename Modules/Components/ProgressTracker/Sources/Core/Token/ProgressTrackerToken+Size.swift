//
//  ProgressTrackerToken+Size.swift
//  SparkComponentProgressTracker
//
//  Created by Robin Lemaire on 17/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import Foundation

public extension ProgressTrackerToken {

    /// Contains the theme-independent size values of the ProgressTracker.
    struct Size: Equatable {

        // MARK: - Properties

        /// The size of the icon inside the indicator.
        public let icon: CGFloat = 16

        /// The thickness of the track.
        public let trackThickness: CGFloat = 1

        /// The minimum length of the track.
        public let trackMinLength: CGFloat = 1

        // MARK: - Methods

        /// The width and the height of the indicator.
        public func indicator(_ size: ProgressTrackerIndicatorSize) -> CGFloat {
            return switch size {
            case .small: 16
            case .medium: 24
            case .large: 32
            case .custom(let value): max(value, 0)
            }
        }

        /// The content (text, icon or custom view) of the indicator
        /// is displayed only from the **medium** size.
        public func isIndicatorContentVisible(_ size: ProgressTrackerIndicatorSize) -> Bool {
            return self.indicator(size) >= self.indicator(.medium)
        }
    }
}
