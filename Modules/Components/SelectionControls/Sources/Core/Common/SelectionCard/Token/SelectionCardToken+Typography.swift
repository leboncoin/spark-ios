//
//  SelectionCardToken+Typography.swift
//  SparkComponentSelectionControls
//
//  Created by Robin Lemaire on 02/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SparkTheming

// MARK: - Typography

public extension SelectionCardToken {

    /// Contains the typography token values of the SelectionCard.
    struct Typography: Equatable {

        // MARK: - Properties

        let theme: any Theme

        /// The font token of the title.
        public var title: any TypographyFontToken {
            return self.theme.typography.headline2
        }

        /// The font token of the description.
        public var description: any TypographyFontToken {
            return self.theme.typography.body1
        }

        // MARK: - Equatable

        public static func == (lhs: Typography, rhs: Typography) -> Bool {
            return lhs.theme.equals(rhs.theme)
        }
    }
}
