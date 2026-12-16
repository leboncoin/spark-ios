//
//  ComponentToken+FormFieldExtension.swift
//  SparkComponentFormField
//
//  Created by Robin Lemaire on 11/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SparkTheming

public extension ComponentToken {

    /// The token values of the FormField component derived from the theme.
    var formField: FormFieldToken {
        return .init(theme: self.theme)
    }
}
