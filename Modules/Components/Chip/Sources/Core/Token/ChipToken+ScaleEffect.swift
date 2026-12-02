//
//  ChipToken+ScaleEffect.swift
//  SparkComponentChip
//
//  Created by Robin Lemaire on 01/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import Foundation

// MARK: - Scale Effect

public extension ChipToken {

    /// Contains the theme-independent scale effect values of the Chip.
    struct ScaleEffect: Equatable {

        // MARK: - Methods

        /// The scale effect of the chip. One when not pressed.
        public func value(isPressed: Bool) -> CGFloat {
            return isPressed ? 1.04 : 1.0
        }
    }
}
