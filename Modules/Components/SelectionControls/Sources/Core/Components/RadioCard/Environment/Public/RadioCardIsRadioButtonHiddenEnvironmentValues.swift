//
//  RadioCardIsRadioButtonHiddenEnvironmentValues.swift
//  SparkComponentSelectionControls
//
//  Created by Robin Lemaire on 02/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI

extension EnvironmentValues {
    @Entry var radioCardIsRadioButtonHidden: Bool = false
}

public extension View {

    /// Hide or show the **radio button** on the ``SparkRadioCard``.
    ///
    /// When the radio button is hidden, the selected state is only displayed by the border of the card.
    /// All the cards of a group should have the same value,
    /// so set it on the group (``SparkRadioCardGroup``).
    ///
    /// The default value for this property is *false*.
    func sparkRadioCardIsRadioButtonHidden(_ isHidden: Bool) -> some View {
        self.environment(\.radioCardIsRadioButtonHidden, isHidden)
    }
}
