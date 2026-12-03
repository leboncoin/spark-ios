//
//  EnvironmentTheme+SelectionCardTokenExtension.swift
//  SparkComponentSelectionControls
//
//  Created by Robin Lemaire on 02/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SparkCommon

extension EnvironmentTheme {

    // MARK: - Private Properties

    private var selectionCardToken: SelectionCardToken {
        self.value.component.selectionCard
    }

    // MARK: - Properties

    var selectionCardBorder: SelectionCardToken.Border {
        self.selectionCardToken.border
    }

    var selectionCardColors: SelectionCardToken.Colors {
        self.selectionCardToken.colors
    }

    var selectionCardLayout: SelectionCardToken.Layout {
        self.selectionCardToken.layout
    }

    var selectionCardOpacity: SelectionCardToken.Opacity {
        self.selectionCardToken.opacity
    }

    var selectionCardTypography: SelectionCardToken.Typography {
        self.selectionCardToken.typography
    }

    var selectionCardScaleEffect: SelectionCardToken.ScaleEffect {
        self.selectionCardToken.scaleEffect
    }

    var selectionCardAnimation: SelectionCardToken.Animation {
        self.selectionCardToken.animation
    }
}
