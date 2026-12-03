//
//  SelectionCardToken+Colors.swift
//  SparkComponentSelectionControls
//
//  Created by Robin Lemaire on 02/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SparkTheming

// MARK: - Colors

public extension SelectionCardToken {

    /// Contains the color token values of the SelectionCard.
    struct Colors: Equatable {

        // MARK: - Properties

        let theme: any Theme

        /// The color of the title.
        public var title: any ColorToken {
            return self.theme.colors.base.onSurface
        }

        /// The color of the description.
        public var description: any ColorToken {
            return self.theme.colors.base.onSurface
        }

        // MARK: - Methods

        /// The background color of the container.
        public func containerBackground(isPressed: Bool) -> any ColorToken {
            let colors = self.theme.colors

            return isPressed ? colors.states.surfacePressed : colors.base.surface
        }

        /// The border color of the container.
        ///
        /// With the **error** intent, the border is always the error color (selected or not).
        public func containerBorder(intent: SelectionControlsIntent, isSelected: Bool) -> any ColorToken {
            let colors = self.theme.colors

            return switch intent {
            case .error: colors.feedback.error
            case .support: isSelected ? colors.support.support : colors.base.outline
            }
        }

        // MARK: - Equatable

        public static func == (lhs: Colors, rhs: Colors) -> Bool {
            return lhs.theme.equals(rhs.theme)
        }
    }
}
