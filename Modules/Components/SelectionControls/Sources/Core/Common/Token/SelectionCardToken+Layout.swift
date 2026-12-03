//
//  SelectionCardToken+Layout.swift
//  SparkComponentSelectionControls
//
//  Created by Robin Lemaire on 02/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import Foundation
import SparkTheming

// MARK: - Layout

public extension SelectionCardToken {

    /// Contains the layout token values of the SelectionCard.
    struct Layout: Equatable {

        // MARK: - Properties

        let theme: any Theme

        /// The padding inside the container.
        public var padding: CGFloat {
            return self.theme.layout.spacing.large
        }

        /// The spacing between the control and the content.
        public var spacing: CGFloat {
            return self.theme.layout.spacing.large
        }

        /// The spacing between the title, the description and the addon.
        public var contentSpacing: CGFloat {
            return self.theme.layout.spacing.small
        }

        /// The spacing between the cards of a group.
        public var groupSpacing: CGFloat {
            return self.theme.layout.spacing.large
        }

        // MARK: - Equatable

        public static func == (lhs: Layout, rhs: Layout) -> Bool {
            return lhs.theme.equals(rhs.theme)
        }
    }
}
