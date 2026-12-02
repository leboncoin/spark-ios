//
//  ChipToken+Animation.swift
//  SparkComponentChip
//
//  Created by Robin Lemaire on 01/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import Foundation

// MARK: - Animation

public extension ChipToken {

    /// Contains the theme-independent animation values of the Chip.
    struct Animation: Equatable {

        // MARK: - Properties

        /// The duration of the pressed animation.
        public let pressedDuration: TimeInterval = 0.15
    }
}
