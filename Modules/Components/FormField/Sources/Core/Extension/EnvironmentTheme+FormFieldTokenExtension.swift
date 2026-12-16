//
//  EnvironmentTheme+FormFieldTokenExtension.swift
//  SparkComponentFormField
//
//  Created by Robin Lemaire on 11/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SparkCommon

extension EnvironmentTheme {

    // MARK: - Private Properties

    private var token: FormFieldToken {
        self.value.component.formField
    }

    // MARK: - Properties

    var colors: FormFieldToken.Colors {
        self.token.colors
    }

    var typography: FormFieldToken.Typography {
        self.token.typography
    }

    var layout: FormFieldToken.Layout {
        self.token.layout
    }

    var opacity: FormFieldToken.Opacity {
        self.token.opacity
    }

    var size: FormFieldToken.Size {
        self.token.size
    }
}
