//
//  FormFieldRequiredStyleEnvironmentValues.swift
//  SparkComponentFormField
//
//  Created by Robin Lemaire on 11/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI

extension EnvironmentValues {
    @Entry var formFieldRequiredStyle: FormFieldRequiredStyle = .default
}

public extension View {

    /// Set the **required style** on the ``SparkFormField``.
    /// Only used when ``sparkFormFieldIsRequired(_:)`` is true.
    ///
    /// The default value for this property is *FormFieldRequiredStyle.default*.
    func sparkFormFieldRequiredStyle(_ requiredStyle: FormFieldRequiredStyle) -> some View {
        self.environment(\.formFieldRequiredStyle, requiredStyle)
    }
}
