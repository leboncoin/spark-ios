//
//  SelectionCardToken+ScaleEffect.swift
//  SparkComponentSelectionControls
//
//  Created by Robin Lemaire on 02/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import Foundation

// MARK: - Scale Effect

public extension SelectionCardToken {

    /// Contains the theme-independent scale effect values of the SelectionCard.
    struct ScaleEffect: Equatable {

        // MARK: - Methods

        /// The scale effect of the card. One when not pressed.
        public func value(isPressed: Bool) -> CGFloat {
            return isPressed ? 1.02 : 1.0
        }
    }
}
