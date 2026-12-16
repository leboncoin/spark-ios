//
//  FormFieldToken+Layout.swift
//  SparkComponentFormField
//
//  Created by Robin Lemaire on 11/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import Foundation
import SparkTheming

// MARK: - Layout

public extension FormFieldToken {

    /// Contains the layout token values of the FormField.
    struct Layout: Equatable {

        // MARK: - Properties

        let theme: any Theme

        /// The spacing between the subviews (header, component, footer, icons and texts).
        public var spacing: CGFloat {
            return self.theme.layout.spacing.small
        }

        /// The spacing between the title and the next subview (description or component).
        /// The clear button keeps the default spacing.
        public var titleSpacing: CGFloat {
            return self.theme.layout.spacing.medium
        }

        // MARK: - Equatable

        public static func == (lhs: Layout, rhs: Layout) -> Bool {
            return lhs.theme.equals(rhs.theme)
        }
    }
}
