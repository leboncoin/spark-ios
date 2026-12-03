//
//  SelectionCardToken+Border.swift
//  SparkComponentSelectionControls
//
//  Created by Robin Lemaire on 02/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import Foundation
import SparkTheming

// MARK: - Border

public extension SelectionCardToken {

    /// Contains the border token values of the SelectionCard.
    struct Border: Equatable {

        // MARK: - Properties

        let theme: any Theme

        /// The border radius of the container.
        public var containerRadius: CGFloat {
            return self.theme.border.radius.medium
        }

        // MARK: - Methods

        /// The border width of the container. Thicker when the card is selected.
        public func containerWidth(isSelected: Bool) -> CGFloat {
            let width = self.theme.border.width

            return isSelected ? width.medium : width.small
        }

        // MARK: - Equatable

        public static func == (lhs: Border, rhs: Border) -> Bool {
            return lhs.theme.equals(rhs.theme)
        }
    }
}
