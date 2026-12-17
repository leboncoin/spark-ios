//
//  FormFieldStateEnvironmentValues.swift
//  SparkComponentFormField
//
//  Created by Robin Lemaire on 11/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI

extension EnvironmentValues {
    @Entry var formFieldState: FormFieldState = .default
}

public extension View {

    /// Set the **state** on the ``SparkFormField``.
    ///
    /// The default value for this property is *FormFieldState.default*.
    func sparkFormFieldState(_ state: FormFieldState) -> some View {
        self.environment(\.formFieldState, state)
    }
}
