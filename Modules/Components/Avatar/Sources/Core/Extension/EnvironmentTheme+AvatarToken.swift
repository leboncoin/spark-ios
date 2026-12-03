//
//  EnvironmentTheme+AvatarToken.swift
//  SparkComponentAvatar
//
//  Created by Robin Lemaire on 23/10/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SparkCommon

extension EnvironmentTheme {

    // MARK: - Private Properties

    private var token: AvatarToken {
        self.value.component.avatar
    }

    // MARK: - Properties

    var animation: AvatarToken.Animation {
        self.token.animation
    }

    var border: AvatarToken.Border {
        self.token.border
    }

    var colors: AvatarToken.Colors {
        self.token.colors
    }

    var cornerViewOffset: AvatarToken.CornerViewOffset {
        self.token.cornerViewOffset
    }

    var layout: AvatarToken.Layout {
        self.token.layout
    }

    var opacity: AvatarToken.Opacity {
        self.token.opacity
    }

    var scaleEffect: AvatarToken.ScaleEffect {
        self.token.scaleEffect
    }

    var size: AvatarToken.Size {
        self.token.size
    }

    var typography: AvatarToken.Typography {
        self.token.typography
    }
}
