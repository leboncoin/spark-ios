//
//  EnvironmentTheme+ChipTokenExtension.swift
//  SparkComponentChip
//
//  Created by Robin Lemaire on 01/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SparkCommon

extension EnvironmentTheme {

    // MARK: - Private Properties

    private var token: ChipToken {
        self.value.component.chip
    }

    // MARK: - Properties

    var alignment: ChipToken.Alignment {
        self.token.alignment
    }

    var animation: ChipToken.Animation {
        self.token.animation
    }

    var border: ChipToken.Border {
        self.token.border
    }

    var colors: ChipToken.Colors {
        self.token.colors
    }

    var layout: ChipToken.Layout {
        self.token.layout
    }

    var opacity: ChipToken.Opacity {
        self.token.opacity
    }

    var scaleEffect: ChipToken.ScaleEffect {
        self.token.scaleEffect
    }

    var size: ChipToken.Size {
        self.token.size
    }

    var typography: ChipToken.Typography {
        self.token.typography
    }
}
