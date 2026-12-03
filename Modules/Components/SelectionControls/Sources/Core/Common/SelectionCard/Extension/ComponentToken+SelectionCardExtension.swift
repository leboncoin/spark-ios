//
//  ComponentToken+SelectionCardExtension.swift
//  SparkComponentSelectionControls
//
//  Created by Robin Lemaire on 02/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SparkTheming

public extension ComponentToken {

    /// The token values of the selection cards (``SparkRadioCard`` and ``SparkCheckboxCard``) derived from the theme.
    var selectionCard: SelectionCardToken {
        return .init(theme: self.theme)
    }
}
