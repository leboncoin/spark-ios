//
//  FormFieldIsRequiredEnvironmentValues.swift
//  SparkComponentFormField
//
//  Created by Robin Lemaire on 11/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import SwiftUI

extension EnvironmentValues {
    @Entry var formFieldIsRequired: Bool = false
}

public extension View {

    /// Set the **isRequired** on the ``SparkFormField``.
    /// If true, an asterisk is added at the end of the title.
    ///
    /// The default value for this property is *false*.
    func sparkFormFieldIsRequired(_ isRequired: Bool) -> some View {
        self.environment(\.formFieldIsRequired, isRequired)
    }
}
