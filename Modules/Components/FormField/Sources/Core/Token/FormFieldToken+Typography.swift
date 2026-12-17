//
//  FormFieldToken+Typography.swift
//  SparkComponentFormField
//
//  Created by Robin Lemaire on 11/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SparkTheming

// MARK: - Typography

public extension FormFieldToken {

    /// Contains the typography token values of the FormField.
    struct Typography: Equatable {

        // MARK: - Properties

        let theme: any Theme

        /// The font of the title.
        public var title: any TypographyFontToken {
            return self.theme.typography.body1Highlight
        }

        /// The font of the required marker (*) displayed after the title.
        public var required: any TypographyFontToken {
            return self.theme.typography.caption
        }

        /// The font of the description.
        public var description: any TypographyFontToken {
            return self.theme.typography.body2
        }

        /// The font of the clear button.
        public var clearButton: any TypographyFontToken {
            return self.theme.typography.body2
        }

        /// The font of the helper.
        public var helper: any TypographyFontToken {
            return self.theme.typography.caption
        }

        /// The font of the counter.
        public var counter: any TypographyFontToken {
            return self.theme.typography.caption
        }

        // MARK: - Equatable

        public static func == (lhs: Typography, rhs: Typography) -> Bool {
            return lhs.theme.equals(rhs.theme)
        }
    }
}
