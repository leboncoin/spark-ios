//
//  FormFieldToken+Opacity.swift
//  SparkComponentFormField
//
//  Created by Robin Lemaire on 11/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import Foundation
import SparkTheming

// MARK: - Opacity

public extension FormFieldToken {

    /// Contains the opacity token values of the FormField.
    struct Opacity: Equatable {

        // MARK: - Properties

        let theme: any Theme

        // MARK: - Methods

        /// The opacity of the texts (title, description, helper, counter, clear button).
        public func text(isEnabled: Bool) -> CGFloat {
            return isEnabled ? self.theme.dims.none : self.theme.dims.dim3
        }

        // MARK: - Equatable

        public static func == (lhs: Opacity, rhs: Opacity) -> Bool {
            return lhs.theme.equals(rhs.theme)
        }
    }
}
