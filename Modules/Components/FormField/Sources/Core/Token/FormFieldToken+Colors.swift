//
//  FormFieldToken+Colors.swift
//  SparkComponentFormField
//
//  Created by Robin Lemaire on 11/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SparkTheming

// MARK: - Colors

public extension FormFieldToken {

    /// Contains the color token values of the FormField.
    struct Colors: Equatable {

        // MARK: - Properties

        let theme: any Theme

        /// The color of the title.
        public var title: any ColorToken {
            return self.theme.colors.base.onSurface
        }

        /// The color of the required marker (*) displayed after the title.
        public var required: any ColorToken {
            return self.dimmedOnSurface
        }

        /// The color of the description.
        public var description: any ColorToken {
            return self.dimmedOnSurface
        }

        /// The color of the clear button.
        public var clearButton: any ColorToken {
            return self.theme.colors.feedback.onNeutralContainer
        }

        /// The color of the counter.
        public var counter: any ColorToken {
            return self.dimmedOnSurface
        }

        // MARK: - Private Properties

        private var dimmedOnSurface: any ColorToken {
            return self.theme.colors.base.onSurface.opacity(self.theme.dims.dim1)
        }

        // MARK: - Methods

        /// The color of the helper (text and image).
        public func helper(state: FormFieldState) -> any ColorToken {
            return switch state {
            case .default, .info, .success, .alert: self.dimmedOnSurface
            case .error: self.theme.colors.feedback.error
            }
        }

        // MARK: - Equatable

        public static func == (lhs: Colors, rhs: Colors) -> Bool {
            return lhs.theme.equals(rhs.theme)
        }
    }
}
