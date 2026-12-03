//
//  CheckboxCardIsCheckboxHiddenEnvironmentValues.swift
//  SparkComponentSelectionControls
//
//  Created by Robin Lemaire on 02/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI

extension EnvironmentValues {
    @Entry var checkboxCardIsCheckboxHidden: Bool = false
}

public extension View {

    /// Hide or show the **checkbox** on the ``SparkCheckboxCard``.
    ///
    /// When the checkbox is hidden, the selected state is only displayed by the border of the card.
    /// All the cards of a group should have the same value,
    /// so set it on the group (``SparkCheckboxCardGroup``).
    ///
    /// The default value for this property is *false*.
    func sparkCheckboxCardIsCheckboxHidden(_ isHidden: Bool) -> some View {
        self.environment(\.checkboxCardIsCheckboxHidden, isHidden)
    }
}
