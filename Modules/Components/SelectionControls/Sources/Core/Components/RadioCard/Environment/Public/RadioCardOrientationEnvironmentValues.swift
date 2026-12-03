//
//  RadioCardOrientationEnvironmentValues.swift
//  SparkComponentSelectionControls
//
//  Created by Robin Lemaire on 02/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI

extension EnvironmentValues {
    @Entry var radioCardOrientation: SelectionCardOrientation = .default
}

public extension View {

    /// Set the **orientation** of the content on the ``SparkRadioCard``.
    ///
    /// All the cards of a group must have the same orientation,
    /// so set it on the group (``SparkRadioCardGroup``).
    ///
    /// The default value for this property is *SelectionCardOrientation.horizontal*.
    func sparkRadioCardOrientation(_ orientation: SelectionCardOrientation) -> some View {
        self.environment(\.radioCardOrientation, orientation)
    }
}
