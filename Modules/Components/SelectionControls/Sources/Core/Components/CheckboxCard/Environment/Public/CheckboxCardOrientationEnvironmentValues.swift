//
//  CheckboxCardOrientationEnvironmentValues.swift
//  SparkComponentSelectionControls
//
//  Created by Robin Lemaire on 02/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI

extension EnvironmentValues {
    @Entry var checkboxCardOrientation: SelectionCardOrientation = .default
}

public extension View {

    /// Set the **orientation** of the content on the ``SparkCheckboxCard``.
    ///
    /// All the cards of a group must have the same orientation,
    /// so set it on the group (``SparkCheckboxCardGroup``).
    ///
    /// The default value for this property is *SelectionCardOrientation.horizontal*.
    func sparkCheckboxCardOrientation(_ orientation: SelectionCardOrientation) -> some View {
        self.environment(\.checkboxCardOrientation, orientation)
    }
}
